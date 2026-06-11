import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:careeros_mobile/domain/models/user_tracking_model.dart';

// ─── Repository contract ──────────────────────────────────────────────────────
// NOTE: This interface is intentionally preserved unchanged so that all
// providers and tests that depend on it require no modification.
abstract class TrackingRepository {
  Future<List<UserTrackingModel>> fetchUserTrackedJobs(String userId);
  Future<void> trackJob({required String userId, required String jobId, required String status});
  Future<void> untrackJob({required String userId, required String jobId});
  Future<void> updateNotificationToggle({required String userId, required String jobId, required bool enabled});
}

// ─── S1 Zero-Trust implementation ────────────────────────────────────────────
//
// SECURITY ARCHITECTURE:
//   READ  — Direct PostgREST SELECT on `v5_tracked_recruitments`
//           (RLS SELECT policy protects row-level visibility).
//   WRITE — All mutations routed through the `toggle_job_tracking` Edge Function.
//           The Supabase Flutter SDK automatically injects the signed JWT into
//           the Authorization header on `functions.invoke()` calls, so user
//           identity is validated server-side from the JWT — never from the body.
//
// The client NEVER holds or uses the Supabase service_role key.
// ─────────────────────────────────────────────────────────────────────────────
class SupabaseTrackingRepository implements TrackingRepository {
  final SupabaseClient supabase;

  SupabaseTrackingRepository(this.supabase);

  // ── READ (unchanged — SELECT is still permitted from the client) ─────────────
  @override
  Future<List<UserTrackingModel>> fetchUserTrackedJobs(String userId) async {
    // Updated to match PRD table name: v5_tracked_recruitments
    final response = await supabase
        .from('v5_tracked_recruitments')
        .select()
        .eq('user_id', userId);

    final rawList = List<Map<String, dynamic>>.from(response as List);
    return rawList.map((json) => UserTrackingModel.fromJson(json)).toList();
  }

  // ── WRITE: track — routes through Edge Function ───────────────────────────────
  @override
  Future<void> trackJob({
    required String userId,
    required String jobId,
    required String status,
  }) async {
    // userId parameter is accepted to maintain the interface contract,
    // but is intentionally IGNORED here — the Edge Function resolves the
    // user UUID from the signed JWT to prevent privilege-escalation attacks.
    final response = await supabase.functions.invoke(
      'toggle_job_tracking',
      body: {
        'job_id': jobId,
        'action': 'track',
        // No user_id in body — server derives it from JWT Authorization header.
      },
    );

    _assertEdgeFunctionSuccess(response, operation: 'track', jobId: jobId);
  }

  // ── WRITE: untrack — routes through Edge Function ─────────────────────────────
  @override
  Future<void> untrackJob({
    required String userId,
    required String jobId,
  }) async {
    // Same pattern: userId param ignored, identity is server-side JWT-derived.
    final response = await supabase.functions.invoke(
      'toggle_job_tracking',
      body: {
        'job_id': jobId,
        'action': 'untrack',
      },
    );

    _assertEdgeFunctionSuccess(response, operation: 'untrack', jobId: jobId);
  }

  // ── updateNotificationToggle (scope: S2 — kept as direct write for now) ──────
  // TODO(S2): Migrate to a dedicated `update_notification_prefs` Edge Function.
  @override
  Future<void> updateNotificationToggle({
    required String userId,
    required String jobId,
    required bool enabled,
  }) async {
    await supabase.from('v5_tracked_recruitments').update({
      'notifications_enabled': enabled,
      'updated_at': DateTime.now().toUtc().toIso8601String(),
    }).eq('user_id', userId).eq('job_id', jobId);
  }

  // ── Private helper: parse Edge Function response and surface errors cleanly ───
  void _assertEdgeFunctionSuccess(
    FunctionResponse response, {
    required String operation,
    required String jobId,
  }) {
    final data = response.data;

    // HTTP-level errors (network, 4xx, 5xx)
    if (response.status != 200) {
      final errMsg = (data is Map ? data['error'] : null) as String?
          ?? 'Edge Function returned HTTP ${response.status}';
      throw TrackingException(
        message: errMsg,
        code: (data is Map ? data['code'] : null) as String? ?? 'HTTP_ERROR',
        operation: operation,
        jobId: jobId,
      );
    }

    // Application-level errors (success: false in 200 body)
    if (data is Map && data['success'] == false) {
      throw TrackingException(
        message: data['error']?.toString() ?? 'Unknown error from Edge Function.',
        code: data['code']?.toString() ?? 'UNKNOWN',
        operation: operation,
        jobId: jobId,
      );
    }
  }
}

// ─── Typed exception for clean error handling in the provider ─────────────────
class TrackingException implements Exception {
  final String message;
  final String code;
  final String operation;
  final String jobId;

  const TrackingException({
    required this.message,
    required this.code,
    required this.operation,
    required this.jobId,
  });

  @override
  String toString() =>
      'TrackingException[$code] on $operation(jobId=$jobId): $message';
}
