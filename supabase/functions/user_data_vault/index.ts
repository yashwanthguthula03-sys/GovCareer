// @ts-nocheck
import { serve } from 'https://deno.land/std@0.177.0/http/server.ts'
import { createClient } from 'https://esm.sh/@supabase/supabase-js@2'

// ─────────────────────────────────────────────────────────────────────────────
// user_data_vault — Edge Function
//
// Apple Health-level data control for the user.
// All destructive operations require JWT auth — userId from JWT only.
//
// Actions:
//   export_data           → Returns JSON export of all user data
//   delete_eligibility    → Clears DOB, category, qualification fields only
//   delete_career_history → Hard-deletes all career_events
//   delete_career_graph   → Clears career_graph (sectors, goals, streams)
//   delete_account        → Soft-deletes user with 7-day grace period
//   cancel_deletion       → Cancels pending account deletion (within grace period)
// ─────────────────────────────────────────────────────────────────────────────

const corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
}

serve(async (req: Request) => {
  if (req.method === 'OPTIONS') {
    return new Response('ok', { headers: corsHeaders })
  }

  try {
    // ── 1. JWT Auth ─────────────────────────────────────────────────────────
    const authHeader = req.headers.get('Authorization')
    if (!authHeader?.startsWith('Bearer ')) {
      return new Response(JSON.stringify({ error: 'Unauthorized' }), {
        status: 401, headers: { ...corsHeaders, 'Content-Type': 'application/json' }
      })
    }

    const adminClient = createClient(
      Deno.env.get('SUPABASE_URL')!,
      Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!,
      { auth: { autoRefreshToken: false, persistSession: false } }
    )

    const { data: { user }, error: authError } = await adminClient.auth.getUser(
      authHeader.replace('Bearer ', '')
    )

    if (authError || !user) {
      return new Response(JSON.stringify({ error: 'Unauthorized' }), {
        status: 401, headers: { ...corsHeaders, 'Content-Type': 'application/json' }
      })
    }

    const userId = user.id
    const { action } = await req.json()

    // ── 2. Dispatch ─────────────────────────────────────────────────────────
    switch (action) {

      case 'export_data': {
        const [profile, events, graph, trackedJobs] = await Promise.all([
          adminClient.from('user_profiles').select('*').eq('user_id', userId).maybeSingle(),
          adminClient.from('career_events').select('*, recruitments(title, sector_key)').eq('user_id', userId).order('occurred_at', { ascending: false }),
          adminClient.from('career_graph').select('*').eq('user_id', userId).maybeSingle(),
          adminClient.from('v5_tracked_recruitments').select('*, recruitments(title, sector_key)').eq('user_id', userId),
        ])

        const exportData = {
          export_date: new Date().toISOString(),
          export_version: '1.0',
          user_id: userId,
          profile: profile.data,
          career_graph: graph.data,
          career_events: events.data ?? [],
          tracked_jobs: trackedJobs.data ?? [],
          total_events: events.data?.length ?? 0,
        }

        return new Response(JSON.stringify({ success: true, data: exportData }), {
          status: 200, headers: { ...corsHeaders, 'Content-Type': 'application/json' }
        })
      }

      case 'delete_eligibility': {
        // Clears sensitive eligibility fields only — keeps career history intact
        const { error } = await adminClient
          .from('user_profiles')
          .update({
            date_of_birth: null,
            category: null,
            highest_degree: null,
            state: null,
            branch: null,
            updated_at: new Date().toISOString(),
          })
          .eq('user_id', userId)

        if (error) throw error

        return new Response(JSON.stringify({
          success: true,
          message: 'Eligibility profile cleared. Your career history is preserved.',
        }), {
          status: 200, headers: { ...corsHeaders, 'Content-Type': 'application/json' }
        })
      }

      case 'delete_career_history': {
        // Hard-deletes all career events — irreversible
        const { error } = await adminClient
          .from('career_events')
          .delete()
          .eq('user_id', userId)

        if (error) throw error

        // Also reset career graph computed data
        await adminClient
          .from('career_graph')
          .update({
            sector_interest_scores: {},
            total_events_processed: 0,
            last_computed_at: new Date().toISOString(),
          })
          .eq('user_id', userId)

        return new Response(JSON.stringify({
          success: true,
          message: 'Career history deleted. This action cannot be undone.',
        }), {
          status: 200, headers: { ...corsHeaders, 'Content-Type': 'application/json' }
        })
      }

      case 'delete_career_graph': {
        // Resets the career graph — sector interests, prep streams, goals
        const { error } = await adminClient
          .from('career_graph')
          .upsert({
            user_id: userId,
            tracked_sectors: [],
            sector_interest_scores: {},
            preparation_streams: [],
            exam_attempts: [],
            career_goals: [],
            last_computed_at: new Date().toISOString(),
            total_events_processed: 0,
          }, { onConflict: 'user_id' })

        if (error) throw error

        return new Response(JSON.stringify({
          success: true,
          message: 'Career Intelligence data cleared. Your event history is preserved.',
        }), {
          status: 200, headers: { ...corsHeaders, 'Content-Type': 'application/json' }
        })
      }

      case 'delete_account': {
        // Soft-delete with 7-day grace period
        // Hard-delete is handled by a scheduled Supabase function after grace period
        const deletionScheduledFor = new Date(Date.now() + 7 * 24 * 60 * 60 * 1000)

        const { error } = await adminClient
          .from('user_profiles')
          .update({
            deletion_requested_at: new Date().toISOString(),
            deletion_scheduled_for: deletionScheduledFor.toISOString(),
            is_deletion_pending: true,
          })
          .eq('user_id', userId)

        if (error) throw error

        return new Response(JSON.stringify({
          success: true,
          message: 'Account deletion scheduled. You have 7 days to cancel.',
          deletion_scheduled_for: deletionScheduledFor.toISOString(),
        }), {
          status: 200, headers: { ...corsHeaders, 'Content-Type': 'application/json' }
        })
      }

      case 'cancel_deletion': {
        const { data: profile, error: fetchError } = await adminClient
          .from('user_profiles')
          .select('deletion_scheduled_for, is_deletion_pending')
          .eq('user_id', userId)
          .maybeSingle()

        if (fetchError) throw fetchError

        if (!profile?.is_deletion_pending) {
          return new Response(JSON.stringify({ error: 'No pending deletion to cancel' }), {
            status: 400, headers: { ...corsHeaders, 'Content-Type': 'application/json' }
          })
        }

        const { error } = await adminClient
          .from('user_profiles')
          .update({
            deletion_requested_at: null,
            deletion_scheduled_for: null,
            is_deletion_pending: false,
          })
          .eq('user_id', userId)

        if (error) throw error

        return new Response(JSON.stringify({
          success: true,
          message: 'Account deletion cancelled. Welcome back!',
        }), {
          status: 200, headers: { ...corsHeaders, 'Content-Type': 'application/json' }
        })
      }

      default:
        return new Response(JSON.stringify({ error: `Unknown action: ${action}` }), {
          status: 400, headers: { ...corsHeaders, 'Content-Type': 'application/json' }
        })
    }

  } catch (error) {
    console.error('user_data_vault error:', error)
    return new Response(JSON.stringify({ error: error.message }), {
      status: 500, headers: { ...corsHeaders, 'Content-Type': 'application/json' }
    })
  }
})
