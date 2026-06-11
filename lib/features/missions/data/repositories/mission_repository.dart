import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:careeros_mobile/core/network/supabase_provider.dart';
import 'package:careeros_mobile/features/missions/data/models/mission_model.dart';

class MissionRepositoryException implements Exception {
  final String message;
  MissionRepositoryException(this.message);
  @override
  String toString() => 'MissionRepositoryException: $message';
}

final missionRepositoryProvider = Provider<MissionRepository>((ref) {
  return MissionRepository(ref.watch(supabaseClientProvider));
});

class MissionRepository {
  final SupabaseClient _supabase;

  MissionRepository(this._supabase);

  /// Retrieves the user's missions, ordered by creation date.
  Future<List<Mission>> fetchTodayMissions(String userId) async {
    try {
      final data = await _supabase
          .from('missions')
          .select()
          .eq('user_id', userId)
          .order('created_at', ascending: true);

      return (data as List<dynamic>)
          .map((json) => Mission.fromJson(json as Map<String, dynamic>))
          .toList();
    } on PostgrestException catch (e) {
      throw MissionRepositoryException(e.message);
    } catch (e) {
      throw MissionRepositoryException('An unexpected error occurred while fetching missions.');
    }
  }

  /// Toggles the completion status of a specific mission.
  Future<Mission> toggleMissionStatus(String missionId, bool isCompleted) async {
    try {
      final data = await _supabase
          .from('missions')
          .update({'is_completed': isCompleted})
          .eq('id', missionId)
          .select()
          .single();

      return Mission.fromJson(data);
    } on PostgrestException catch (e) {
      throw MissionRepositoryException(e.message);
    } catch (e) {
      throw MissionRepositoryException('An unexpected error occurred while updating the mission.');
    }
  }
}
