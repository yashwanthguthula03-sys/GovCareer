import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:careeros_mobile/domain/models/user_tracking_model.dart';
import 'package:careeros_mobile/repositories/tracking_repository.dart';

// ─── SnackBar service ─────────────────────────────────────────────────────────
// A GlobalKey<ScaffoldMessengerState> allows the Notifier (which has no
// BuildContext) to imperatively show SnackBars after async failures.
// Wire this key into your MaterialApp:
//   MaterialApp(scaffoldMessengerKey: snackBarKey, ...)
final snackBarKey = GlobalKey<ScaffoldMessengerState>();

void _showErrorSnackBar(String message) {
  snackBarKey.currentState
    ?..clearSnackBars()
    ..showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.wifi_off_rounded, color: Colors.white, size: 18),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF2E3132), // inverse-surface
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 80),
        duration: const Duration(seconds: 4),
        action: SnackBarAction(
          label: 'Retry',
          textColor: const Color(0xFFB2C5FF), // inverse-primary
          onPressed: () {}, // Consumer widget can provide a retry callback
        ),
      ),
    );
}

// ─── Providers ────────────────────────────────────────────────────────────────
final trackingRepositoryProvider = Provider<TrackingRepository>((ref) {
  return SupabaseTrackingRepository(Supabase.instance.client);
});

final userTrackingProvider = StateNotifierProvider<
    UserTrackingNotifier,
    AsyncValue<Map<String, UserTrackingModel>>>((ref) {
  final repository = ref.watch(trackingRepositoryProvider);
  final userId = Supabase.instance.client.auth.currentUser?.id ?? '';
  return UserTrackingNotifier(repository, userId);
});

/// Decoupled helper: a single job card listens to its specific tracking state
/// without triggering a full ListView rebuild when another job is tracked.
final isJobTrackedProvider = Provider.family<bool, String>((ref, jobId) {
  final state = ref.watch(userTrackingProvider);
  return state.maybeWhen(
    data: (map) => map.containsKey(jobId) && map[jobId]!.trackingStatus != 'untracked',
    orElse: () => false,
  );
});

// ─── Notifier ─────────────────────────────────────────────────────────────────
class UserTrackingNotifier
    extends StateNotifier<AsyncValue<Map<String, UserTrackingModel>>> {
  final TrackingRepository _repository;
  final String _userId;

  UserTrackingNotifier(this._repository, this._userId)
      : super(const AsyncValue.loading()) {
    if (_userId.isNotEmpty) {
      _fetchInitialState();
    } else {
      state = const AsyncValue.data({});
    }
  }

  Future<void> _fetchInitialState() async {
    try {
      final list = await _repository.fetchUserTrackedJobs(_userId);
      final map = {for (final item in list) item.jobId: item};
      state = AsyncValue.data(map);
    } catch (e, stack) {
      debugPrint('🔥 FAILED TO FETCH USER TRACKED JOBS: $e');
      state = AsyncValue.error(e, stack);
    }
  }

  // ── toggleTracking ─────────────────────────────────────────────────────────
  //
  // OPTIMISTIC UPDATE FLOW (guaranteed sub-50ms perceived latency):
  //
  //   T+0ms   → Flip local Riverpod state instantly → UI re-renders.
  //   T+0ms   → Fire Edge Function call in background (no await on UI thread).
  //   T+Nms   → Edge Function resolves:
  //               • Success → do nothing (state already correct).
  //               • Failure → revert local state + show SnackBar.
  //
  Future<void> toggleTracking(String jobId, {required bool isTracking}) async {
    if (_userId.isEmpty) {
      debugPrint('⚠️ toggleTracking called while unauthenticated — no-op.');
      return;
    }

    final currentState = state;
    if (currentState is! AsyncData<Map<String, UserTrackingModel>>) return;

    final currentMap = currentState.value;

    // ── Step 1: Snapshot the pre-mutation state for rollback ──────────────────
    final backupMap = Map<String, UserTrackingModel>.from(currentMap);

    // ── Step 2: Optimistic write — immediately update local state ─────────────
    final optimisticMap = Map<String, UserTrackingModel>.from(currentMap);

    if (isTracking) {
      optimisticMap[jobId] = UserTrackingModel(
        id: 'optimistic_${DateTime.now().millisecondsSinceEpoch}',
        userId: _userId,
        jobId: jobId,
        trackingStatus: 'Following',
        notificationsEnabled: true,
      );
    } else {
      optimisticMap.remove(jobId);
    }

    // This setState is synchronous → UI re-renders within the same frame.
    state = AsyncValue.data(optimisticMap);

    // ── Step 3: Fire the Edge Function write in the background ─────────────────
    try {
      if (isTracking) {
        await _repository.trackJob(
          userId: _userId, // Accepted by interface; Edge Fn ignores it (uses JWT).
          jobId: jobId,
          status: 'Following',
        );
      } else {
        await _repository.untrackJob(userId: _userId, jobId: jobId);
      }
      // ✅ Success: state is already correct from Step 2 — nothing to do.
    } on TrackingException catch (e) {
      // ── Step 4a: Revert optimistic state on typed repository error ────────────
      debugPrint('🔥 OPTIMISTIC UPDATE REVERTED [${e.code}] on ${e.operation}(${e.jobId}): ${e.message}');
      state = AsyncValue.data(backupMap);
      _showErrorSnackBar('Unable to update tracking status. Please try again.');
    } catch (e) {
      // ── Step 4b: Revert on any unexpected error ────────────────────────────────
      debugPrint('🔥 OPTIMISTIC UPDATE REVERTED (unexpected): $e');
      state = AsyncValue.data(backupMap);
      _showErrorSnackBar('Unable to update tracking status.');
    }
  }

  // ── toggleNotifications (scope: S2 — preserves existing direct-write for now) ──
  Future<void> toggleNotifications(String jobId, {required bool enabled}) async {
    if (_userId.isEmpty) return;

    final currentState = state;
    if (currentState is! AsyncData<Map<String, UserTrackingModel>>) return;

    final currentMap = currentState.value;
    if (!currentMap.containsKey(jobId)) return;

    final backupMap = Map<String, UserTrackingModel>.from(currentMap);
    final newMap = Map<String, UserTrackingModel>.from(currentMap);

    final oldModel = newMap[jobId]!;
    newMap[jobId] = UserTrackingModel(
      id: oldModel.id,
      userId: oldModel.userId,
      jobId: oldModel.jobId,
      trackingStatus: oldModel.trackingStatus,
      notificationsEnabled: enabled,
    );

    state = AsyncValue.data(newMap);

    try {
      await _repository.updateNotificationToggle(
        userId: _userId,
        jobId: jobId,
        enabled: enabled,
      );
    } catch (e) {
      debugPrint('🔥 NOTIFICATION TOGGLE REVERTED: $e');
      state = AsyncValue.data(backupMap);
      _showErrorSnackBar('Unable to update notification preferences.');
    }
  }
}
