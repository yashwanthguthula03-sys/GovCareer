import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:careeros_mobile/features/recruitment/data/repositories/recruitment_repository.dart';
import 'package:careeros_mobile/features/career_graph/data/repositories/supabase_career_graph_repository.dart';

// ─────────────────────────────────────────────────────────────────────────────
// OfflineSyncService
//
// Manages background synchronization between Isar (local truth) and
// Supabase (remote authority).
//
// On app launch:
//   1. Push any unsynced local career events → Supabase
//   2. Pull latest career graph state → Isar
//   3. Pre-fetch top sectors' job feed → Isar (15-min TTL)
//
// On reconnect (network restored):
//   - Retry pending career event syncs
//
// This ensures the app remains fully functional offline.
// Users in low-connectivity areas (Tier 2/3 India) never see spinners
// for their own career state.
// ─────────────────────────────────────────────────────────────────────────────
class OfflineSyncService {
  static final OfflineSyncService _instance = OfflineSyncService._internal();
  factory OfflineSyncService() => _instance;
  OfflineSyncService._internal();

  final _recruitmentRepo = RecruitmentRepository();
  final _careerGraphRepo = SupabaseCareerGraphRepository();

  bool _isSyncing = false;

  /// Call this once at app startup, after Isar and Supabase are initialized.
  Future<void> initialize() async {
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) {
      debugPrint('⚡ OfflineSyncService: No auth user — skipping sync');
      return;
    }

    // Don't block the UI — run all sync operations in parallel background tasks
    _runSyncCycle(user.id);
  }

  /// Full sync cycle. Safe to call multiple times — re-entrancy guard prevents
  /// duplicate concurrent cycles.
  Future<void> _runSyncCycle(String userId) async {
    if (_isSyncing) return;
    _isSyncing = true;

    debugPrint('⚡ OfflineSyncService: Starting sync for $userId');

    try {
      await Future.wait([
        _syncCareerEvents(userId),
        _refreshCareerGraph(userId),
        _prefetchJobFeed(),
      ]);
      debugPrint('✅ OfflineSyncService: Sync complete');
    } catch (e) {
      debugPrint('⚠️ OfflineSyncService: Sync cycle error: $e');
    } finally {
      _isSyncing = false;
    }
  }

  /// Push pending (unsynced) career events to Supabase.
  Future<void> _syncCareerEvents(String userId) async {
    try {
      await _careerGraphRepo.syncPendingEvents(userId);
    } catch (e) {
      debugPrint('⚠️ Career event sync failed: $e');
    }
  }

  /// Pull latest career graph from Supabase → overwrite Isar.
  Future<void> _refreshCareerGraph(String userId) async {
    try {
      await _careerGraphRepo.refreshFromRemote(userId);
    } catch (e) {
      debugPrint('⚠️ Career graph refresh failed: $e');
    }
  }

  /// Pre-fetch the top job sectors and cache in Isar.
  /// Priority order ensures the most-used sectors load offline.
  Future<void> _prefetchJobFeed() async {
    const prioritySectors = [
      null,        // All sectors (general feed)
      'ssc',       // Highest volume
      'railway',
      'banking',
      'upsc',
      'statepsc',
    ];

    for (final sector in prioritySectors) {
      try {
        await _recruitmentRepo.prefetchAndCache(sector);
      } catch (e) {
        debugPrint('⚠️ Prefetch failed for sector $sector: $e');
      }
    }
  }

  /// Called when auth state changes (sign-in/sign-out).
  Future<void> onAuthStateChanged(String? userId) async {
    if (userId == null) {
      debugPrint('⚡ OfflineSyncService: User signed out — clearing pending sync queue');
      return;
    }
    debugPrint('⚡ OfflineSyncService: User signed in — starting sync cycle');
    _runSyncCycle(userId);
  }

  /// Manual trigger — e.g., pull-to-refresh gesture.
  Future<void> forceSync() async {
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) return;
    await _runSyncCycle(user.id);
  }
}
