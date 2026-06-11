// @ts-nocheck
import { serve } from 'https://deno.land/std@0.177.0/http/server.ts'
import { createClient } from 'https://esm.sh/@supabase/supabase-js@2'

// ─────────────────────────────────────────────────────────────────────────────
// notification_dispatch — Edge Function
//
// 3-Tier Notification Intelligence System.
//
// Tier 1 — CRITICAL: Sent immediately regardless of quiet hours.
//   deadline_tomorrow, admit_card_released, exam_date_changed, result_published
//
// Tier 2 — IMPORTANT: Sent within quiet hours (8am–9pm IST).
//   new_sector_notification, tracking_update, application_status_change
//
// Tier 3 — DISCOVERY: Capped at 2/week per user. Fully optional.
//   recommendation, trending, new_match
//
// Trigger: Call this function via pg_cron every 5 minutes, OR
//          from record_event / scraper when new content is detected.
// ─────────────────────────────────────────────────────────────────────────────

const TIER_1_EVENTS = new Set([
  'DEADLINE_TOMORROW', 'DEADLINE_TODAY', 'ADMIT_CARD_RELEASED',
  'EXAM_DATE_CHANGED', 'RESULT_PUBLISHED', 'VACANCY_CORRECTION',
])

const TIER_2_EVENTS = new Set([
  'NEW_SSC_NOTIFICATION', 'NEW_BANKING_NOTIFICATION', 'NEW_RAILWAYS_NOTIFICATION',
  'NEW_UPSC_NOTIFICATION', 'NEW_STATE_PSC', 'NEW_DEFENCE_NOTIFICATION',
  'NEW_POLICE_NOTIFICATION', 'NEW_TEACHING_NOTIFICATION', 'NEW_PSU_NOTIFICATION',
  'TRACKING_UPDATE', 'APPLICATION_STATUS_CHANGE',
])

const TIER_3_EVENTS = new Set([
  'RECOMMENDED_JOB', 'TRENDING_OPPORTUNITY', 'NEW_SECTOR_MATCH',
  'CAREER_GRAPH_INSIGHT', 'PREP_REMINDER',
])

const QUIET_HOURS_START_IST = 21  // 9 PM
const QUIET_HOURS_END_IST   = 8   // 8 AM
const TIER_3_WEEKLY_CAP     = 2   // Max tier-3 notifications per user per week

const corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
}

serve(async (req: Request) => {
  if (req.method === 'OPTIONS') {
    return new Response('ok', { headers: corsHeaders })
  }

  const adminClient = createClient(
    Deno.env.get('SUPABASE_URL')!,
    Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!,
    { auth: { autoRefreshToken: false, persistSession: false } }
  )

  try {
    const body = await req.json().catch(() => ({}))
    const action = body.action ?? 'dispatch_pending'

    switch (action) {

      // ── Dispatch all pending notifications in outbox ──────────────────────
      case 'dispatch_pending': {
        const results = await dispatchPendingNotifications(adminClient)
        return new Response(JSON.stringify({ success: true, ...results }), {
          status: 200, headers: { ...corsHeaders, 'Content-Type': 'application/json' }
        })
      }

      // ── Queue a new notification ──────────────────────────────────────────
      case 'queue_notification': {
        const { user_id, event_type, title, body: notifBody, recruitment_id, deep_link_path } = body.payload ?? {}
        if (!user_id || !event_type || !title || !notifBody) {
          return new Response(JSON.stringify({ error: 'Missing required fields' }), {
            status: 400, headers: { ...corsHeaders, 'Content-Type': 'application/json' }
          })
        }

        const tier = getTier(event_type)
        const scheduledFor = getScheduledTime(tier)

        const { error } = await adminClient.from('notification_outbox').insert({
          user_id,
          recruitment_id: recruitment_id ?? null,
          tier,
          title,
          body: notifBody,
          deep_link_path: deep_link_path ?? null,
          scheduled_for: scheduledFor,
          not_after: new Date(Date.now() + 48 * 60 * 60 * 1000).toISOString(), // 48h expiry
        })

        if (error) throw error

        return new Response(JSON.stringify({ success: true, tier }), {
          status: 200, headers: { ...corsHeaders, 'Content-Type': 'application/json' }
        })
      }

      default:
        return new Response(JSON.stringify({ error: `Unknown action: ${action}` }), {
          status: 400, headers: { ...corsHeaders, 'Content-Type': 'application/json' }
        })
    }
  } catch (error) {
    console.error('notification_dispatch error:', error)
    return new Response(JSON.stringify({ error: error.message }), {
      status: 500, headers: { ...corsHeaders, 'Content-Type': 'application/json' }
    })
  }
})

// ─────────────────────────────────────────────────────────────────────────────
// Core dispatch logic
// ─────────────────────────────────────────────────────────────────────────────
async function dispatchPendingNotifications(adminClient: any): Promise<{ sent: number, skipped: number, failed: number }> {
  const now = new Date()

  // Fetch pending notifications ready to send
  const { data: pending, error } = await adminClient
    .from('notification_outbox')
    .select('*, auth.users!user_id(email)')
    .eq('status', 'pending')
    .lte('scheduled_for', now.toISOString())
    .or(`not_after.is.null,not_after.gt.${now.toISOString()}`)
    .order('tier', { ascending: true })  // Tier 1 first
    .limit(100)

  if (error) throw error
  if (!pending?.length) return { sent: 0, skipped: 0, failed: 0 }

  let sent = 0, skipped = 0, failed = 0

  for (const notification of pending) {
    try {
      // Check quiet hours for Tier 2 and 3
      if (notification.tier > 1 && isQuietHours(now)) {
        // Reschedule to next allowed window
        const nextWindow = getNextAllowedTime(now)
        await adminClient.from('notification_outbox').update({
          scheduled_for: nextWindow.toISOString(),
        }).eq('id', notification.id)
        skipped++
        continue
      }

      // Tier 3: Check weekly cap
      if (notification.tier === 3) {
        const withinCap = await checkTier3Cap(adminClient, notification.user_id)
        if (!withinCap) {
          await adminClient.from('notification_outbox').update({
            status: 'suppressed',
          }).eq('id', notification.id)
          skipped++
          continue
        }
      }

      // Get user's FCM token from their profile / device registry
      const fcmToken = await getUserFcmToken(adminClient, notification.user_id)
      if (!fcmToken) {
        // Mark as failed — user has no FCM token registered
        await adminClient.from('notification_outbox').update({
          status: 'failed', failure_reason: 'No FCM token',
        }).eq('id', notification.id)
        failed++
        continue
      }

      // Send via FCM (Firebase HTTP v1 API)
      const fcmResponse = await sendFcmNotification({
        token: fcmToken,
        title: notification.title,
        body: notification.body,
        data: {
          tier: notification.tier.toString(),
          deep_link: notification.deep_link_path ?? '',
          recruitment_id: notification.recruitment_id ?? '',
          notification_id: notification.id,
        },
        // Tier 1 = HIGH priority, others = NORMAL
        priority: notification.tier === 1 ? 'high' : 'normal',
      })

      if (fcmResponse.success) {
        await adminClient.from('notification_outbox').update({
          status: 'sent',
          sent_at: new Date().toISOString(),
          attempt_count: notification.attempt_count + 1,
        }).eq('id', notification.id)
        sent++
      } else {
        await adminClient.from('notification_outbox').update({
          status: notification.attempt_count >= 2 ? 'failed' : 'pending',
          attempt_count: notification.attempt_count + 1,
          failure_reason: fcmResponse.error,
          scheduled_for: new Date(Date.now() + 5 * 60 * 1000).toISOString(), // retry in 5 min
        }).eq('id', notification.id)
        failed++
      }
    } catch (e) {
      console.error(`Failed to send notification ${notification.id}:`, e)
      failed++
    }
  }

  return { sent, skipped, failed }
}

// ─────────────────────────────────────────────────────────────────────────────
// Helpers
// ─────────────────────────────────────────────────────────────────────────────
function getTier(eventType: string): number {
  if (TIER_1_EVENTS.has(eventType)) return 1
  if (TIER_2_EVENTS.has(eventType)) return 2
  if (TIER_3_EVENTS.has(eventType)) return 3
  return 2 // default to important
}

function getScheduledTime(tier: number): string {
  const now = new Date()
  if (tier === 1) return now.toISOString()  // Immediate

  // Check if now is in quiet hours
  const istHour = getISTHour(now)
  if (istHour >= QUIET_HOURS_START_IST || istHour < QUIET_HOURS_END_IST) {
    return getNextAllowedTime(now).toISOString()
  }
  return now.toISOString()
}

function isQuietHours(date: Date): boolean {
  const hour = getISTHour(date)
  return hour >= QUIET_HOURS_START_IST || hour < QUIET_HOURS_END_IST
}

function getNextAllowedTime(date: Date): Date {
  const next = new Date(date)
  // Set to 8:30 AM IST next day
  next.setUTCHours(3, 0, 0, 0)  // 8:30 AM IST = 3:00 UTC
  if (next <= date) next.setDate(next.getDate() + 1)
  return next
}

function getISTHour(date: Date): number {
  // IST = UTC + 5:30
  const utcHour = date.getUTCHours()
  const utcMinutes = date.getUTCMinutes()
  return Math.floor((utcHour * 60 + utcMinutes + 330) / 60) % 24
}

async function checkTier3Cap(adminClient: any, userId: string): Promise<boolean> {
  const weekAgo = new Date(Date.now() - 7 * 24 * 60 * 60 * 1000).toISOString()
  const { count } = await adminClient
    .from('notification_outbox')
    .select('id', { count: 'exact', head: true })
    .eq('user_id', userId)
    .eq('tier', 3)
    .eq('status', 'sent')
    .gte('sent_at', weekAgo)

  return (count ?? 0) < TIER_3_WEEKLY_CAP
}

async function getUserFcmToken(adminClient: any, userId: string): Promise<string | null> {
  // FCM token is stored in user's profile metadata or a device_tokens table
  const { data } = await adminClient
    .from('user_profiles')
    .select('fcm_token')
    .eq('user_id', userId)
    .maybeSingle()
  return data?.fcm_token ?? null
}

async function sendFcmNotification(opts: {
  token: string,
  title: string,
  body: string,
  data: Record<string, string>,
  priority: 'high' | 'normal',
}): Promise<{ success: boolean, error?: string }> {
  try {
    const fcmServerKey = Deno.env.get('FCM_SERVER_KEY')
    if (!fcmServerKey) {
      // FCM not configured — log and skip gracefully
      console.warn('FCM_SERVER_KEY not set. Skipping notification dispatch.')
      return { success: true }  // Don't fail outbox processing
    }

    const response = await fetch('https://fcm.googleapis.com/fcm/send', {
      method: 'POST',
      headers: {
        'Authorization': `key=${fcmServerKey}`,
        'Content-Type': 'application/json',
      },
      body: JSON.stringify({
        to: opts.token,
        priority: opts.priority,
        notification: { title: opts.title, body: opts.body },
        data: opts.data,
      }),
    })

    const result = await response.json()
    if (result.success === 1) return { success: true }
    return { success: false, error: result.results?.[0]?.error ?? 'FCM send failed' }

  } catch (e) {
    return { success: false, error: e.message }
  }
}
