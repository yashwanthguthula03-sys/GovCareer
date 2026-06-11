// @ts-nocheck
import { serve } from 'https://deno.land/std@0.177.0/http/server.ts'
import { createClient } from 'https://esm.sh/@supabase/supabase-js@2'

// ─────────────────────────────────────────────────────────────────────────────
// update_career_graph — Edge Function
//
// Handles all writes to career_events and career_graph tables.
// userId is derived ONLY from the server-validated JWT — never from the body.
//
// Actions:
//   record_event    → INSERT into career_events (append-only)
//   update_sectors  → UPSERT career_graph.tracked_sectors
//   update_goals    → UPSERT career_graph.career_goals
//   get_graph       → SELECT career_graph (with computed data)
// ─────────────────────────────────────────────────────────────────────────────

const corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
}

serve(async (req: Request) => {
  // CORS preflight
  if (req.method === 'OPTIONS') {
    return new Response('ok', { headers: corsHeaders })
  }

  try {
    // ── 1. Extract & verify JWT ─────────────────────────────────────────────
    const authHeader = req.headers.get('Authorization')
    if (!authHeader?.startsWith('Bearer ')) {
      return new Response(JSON.stringify({ error: 'Missing authorization header' }), {
        status: 401, headers: { ...corsHeaders, 'Content-Type': 'application/json' }
      })
    }

    // Use service-role admin client to bypass RLS for writes
    const adminClient = createClient(
      Deno.env.get('SUPABASE_URL')!,
      Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!,
      { auth: { autoRefreshToken: false, persistSession: false } }
    )

    // Verify the user token
    const userToken = authHeader.replace('Bearer ', '')
    const { data: { user }, error: authError } = await adminClient.auth.getUser(userToken)

    if (authError || !user) {
      return new Response(JSON.stringify({ error: 'Unauthorized' }), {
        status: 401, headers: { ...corsHeaders, 'Content-Type': 'application/json' }
      })
    }

    // ── 2. Parse request body ───────────────────────────────────────────────
    const { action, payload } = await req.json()
    const userId = user.id  // Derived from JWT — trusted

    // ── 3. Dispatch by action ───────────────────────────────────────────────
    switch (action) {

      case 'record_event': {
        const { recruitment_id, event_type, payload: eventPayload, source, occurred_at } = payload

        // Validate event_type
        const ALLOWED_TYPES = [
          'TRACKED', 'UNTRACKED', 'APPLIED', 'FORM_SUBMITTED', 'FEE_PAID',
          'ADMIT_CARD_DOWNLOADED', 'EXAM_TAKEN', 'RESULT_CHECKED',
          'DOCUMENT_VERIFIED', 'OFFER_RECEIVED', 'JOINED'
        ]
        if (!ALLOWED_TYPES.includes(event_type)) {
          return new Response(JSON.stringify({ error: `Invalid event_type: ${event_type}` }), {
            status: 400, headers: { ...corsHeaders, 'Content-Type': 'application/json' }
          })
        }

        const { data: eventData, error: eventError } = await adminClient
          .from('career_events')
          .insert({
            user_id: userId,
            recruitment_id: recruitment_id ?? null,
            event_type,
            payload: typeof eventPayload === 'string' ? JSON.parse(eventPayload) : (eventPayload ?? {}),
            source: source ?? 'USER',
            occurred_at: occurred_at ?? new Date().toISOString(),
          })
          .select('id')
          .single()

        if (eventError) throw eventError

        // Auto-update career graph after new event
        await _recomputeCareerGraph(adminClient, userId)

        return new Response(JSON.stringify({
          success: true,
          event_id: eventData.id,
        }), {
          status: 200, headers: { ...corsHeaders, 'Content-Type': 'application/json' }
        })
      }

      case 'update_sectors': {
        const { tracked_sectors } = payload
        if (!Array.isArray(tracked_sectors)) {
          return new Response(JSON.stringify({ error: 'tracked_sectors must be an array' }), {
            status: 400, headers: { ...corsHeaders, 'Content-Type': 'application/json' }
          })
        }

        const { error: upsertError } = await adminClient
          .from('career_graph')
          .upsert({
            user_id: userId,
            tracked_sectors,
            updated_at: new Date().toISOString(),
          }, { onConflict: 'user_id' })

        if (upsertError) throw upsertError

        return new Response(JSON.stringify({ success: true }), {
          status: 200, headers: { ...corsHeaders, 'Content-Type': 'application/json' }
        })
      }

      case 'update_goals': {
        const { career_goals } = payload
        if (!Array.isArray(career_goals)) {
          return new Response(JSON.stringify({ error: 'career_goals must be an array' }), {
            status: 400, headers: { ...corsHeaders, 'Content-Type': 'application/json' }
          })
        }

        const { error: upsertError } = await adminClient
          .from('career_graph')
          .upsert({
            user_id: userId,
            career_goals,
            updated_at: new Date().toISOString(),
          }, { onConflict: 'user_id' })

        if (upsertError) throw upsertError

        return new Response(JSON.stringify({ success: true }), {
          status: 200, headers: { ...corsHeaders, 'Content-Type': 'application/json' }
        })
      }

      case 'get_graph': {
        const { data: graph, error: graphError } = await adminClient
          .from('career_graph')
          .select('*')
          .eq('user_id', userId)
          .maybeSingle()

        if (graphError) throw graphError

        return new Response(JSON.stringify({ success: true, graph }), {
          status: 200, headers: { ...corsHeaders, 'Content-Type': 'application/json' }
        })
      }

      default:
        return new Response(JSON.stringify({ error: `Unknown action: ${action}` }), {
          status: 400, headers: { ...corsHeaders, 'Content-Type': 'application/json' }
        })
    }

  } catch (error) {
    console.error('update_career_graph error:', error)
    return new Response(JSON.stringify({ error: error.message }), {
      status: 500, headers: { ...corsHeaders, 'Content-Type': 'application/json' }
    })
  }
})

// ─────────────────────────────────────────────────────────────────────────────
// Helper: Recompute sector interest scores from career_events
// Called automatically after record_event to keep graph fresh
// ─────────────────────────────────────────────────────────────────────────────
async function _recomputeCareerGraph(adminClient: any, userId: string): Promise<void> {
  try {
    // Pull all events for this user with recruitment sector info
    const { data: events } = await adminClient
      .from('career_events')
      .select('event_type, payload, occurred_at, recruitments(sector_key)')
      .eq('user_id', userId)
      .not('recruitment_id', 'is', null)

    if (!events?.length) return

    const weights: Record<string, number> = {
      'APPLIED': 100, 'JOINED': 100, 'EXAM_TAKEN': 80,
      'FORM_SUBMITTED': 60, 'TRACKED': 30,
      'ADMIT_CARD_DOWNLOADED': 20, 'RESULT_CHECKED': 10,
    }

    const rawScores: Record<string, number> = {}

    for (const event of events) {
      const sector = event.recruitments?.sector_key
      if (!sector) continue

      const weight = weights[event.event_type] ?? 0
      const ageMonths = (Date.now() - new Date(event.occurred_at).getTime()) / (1000 * 60 * 60 * 24 * 30)
      const decayFactor = ageMonths > 6 ? 0.5 : 1.0

      rawScores[sector] = (rawScores[sector] ?? 0) + Math.round(weight * decayFactor)
    }

    // Normalize to 0–100
    const maxScore = Math.max(...Object.values(rawScores), 1)
    const normalizedScores: Record<string, number> = {}
    for (const [k, v] of Object.entries(rawScores)) {
      normalizedScores[k] = Math.round((v / maxScore) * 100)
    }

    // Sort sectors by score
    const sortedSectors = Object.entries(normalizedScores)
      .sort(([, a], [, b]) => b - a)
      .map(([k]) => k)

    await adminClient
      .from('career_graph')
      .upsert({
        user_id: userId,
        sector_interest_scores: normalizedScores,
        tracked_sectors: sortedSectors,
        last_computed_at: new Date().toISOString(),
        total_events_processed: events.length,
        updated_at: new Date().toISOString(),
      }, { onConflict: 'user_id' })

  } catch (e) {
    console.error('Graph recomputation error:', e)
    // Non-fatal — client will retry on next sync
  }
}
