import 'package:careeros_mobile/domain/models/career_event_model.dart';
import 'package:careeros_mobile/domain/models/career_graph_model.dart';

// ─────────────────────────────────────────────────────────────────────────────
// CareerGraphRepository — Abstract Contract
//
// All writes go through the Supabase Edge Function `update_career_graph`.
// Reads serve from Isar cache first; Supabase is the authority.
// ─────────────────────────────────────────────────────────────────────────────
abstract class CareerGraphRepository {
  /// Returns the user's current career graph state from Isar cache.
  Future<CareerGraphModel?> getGraph(String userId);

  /// Records a new career event locally (Isar) and queues it for
  /// sync to Supabase via the Edge Function.
  Future<void> recordCareerEvent(CareerEventModel event);

  /// Returns all career events for a specific recruitment (from Isar).
  Future<List<CareerEventModel>> getTimelineForRecruitment(String recruitmentId);

  /// Returns career events for the authenticated user (from Isar, most recent first).
  Future<List<CareerEventModel>> getUserTimeline(String userId, {int limit = 50});

  /// Updates tracked sectors — synced via Edge Function.
  Future<void> updateTrackedSectors(String userId, List<String> sectors);

  /// Updates career goals — synced via Edge Function.
  Future<void> updateCareerGoals(String userId, List<String> goals);

  /// Computes sector interest scores from local event history.
  /// Returns: { 'railway': 85, 'banking': 70, 'ssc': 60 }
  Future<Map<String, int>> computeSectorInterestScores(String userId);

  /// Syncs any unsynced local events to Supabase.
  Future<void> syncPendingEvents(String userId);

  /// Pulls latest graph state from Supabase and writes to Isar.
  Future<void> refreshFromRemote(String userId);
}
