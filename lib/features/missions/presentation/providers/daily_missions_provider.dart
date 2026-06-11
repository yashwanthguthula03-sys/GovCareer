import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:careeros_mobile/features/auth/presentation/providers/auth_provider.dart';
import 'package:careeros_mobile/features/missions/data/models/mission_model.dart';
import 'package:careeros_mobile/features/missions/data/repositories/mission_repository.dart';

part 'daily_missions_provider.g.dart';

@riverpod
class DailyMissionsNotifier extends _$DailyMissionsNotifier {
  @override
  FutureOr<List<Mission>> build() async {
    // 1. Get the current authenticated user ID
    final authState = ref.watch(authNotifierProvider);
    final userId = authState.value?.id;

    if (userId == null) {
      // If no user is logged in, return an empty list
      return [];
    }

    // 2. Fetch the user's missions for today
    try {
      final repo = ref.watch(missionRepositoryProvider);
      return await repo.fetchTodayMissions(userId);
    } catch (e) {
      throw Exception('Failed to load missions: $e');
    }
  }

  /// Toggles the completion status of a mission using Optimistic UI.
  Future<void> toggleMission(String missionId, bool isCompleted) async {
    final userId = ref.read(authNotifierProvider).value?.id;
    if (userId == null) {
      throw Exception('Cannot update mission: User is not authenticated.');
    }

    // Capture the previous state to allow for a rollback if the network fails
    final previousState = state;
    final currentMissions = previousState.value ?? [];

    // Optimistically update the specific mission in the list
    final optimisticMissions = currentMissions.map((mission) {
      if (mission.id == missionId) {
        return mission.copyWith(isCompleted: isCompleted);
      }
      return mission;
    }).toList();

    // 1. Optimistic Update: Immediately update the local state
    state = AsyncValue.data(optimisticMissions);

    try {
      // 2. Network Write: Send the update to Supabase in the background
      final repo = ref.read(missionRepositoryProvider);
      final updatedMission = await repo.toggleMissionStatus(missionId, isCompleted);
      
      // Optionally sync the exact server response back into state
      final syncedMissions = optimisticMissions.map((mission) {
        if (mission.id == missionId) {
          return updatedMission;
        }
        return mission;
      }).toList();

      state = AsyncValue.data(syncedMissions);
    } catch (error) {
      // 3. Rollback: If the network call fails, revert the state to the cache
      state = previousState;
      throw Exception('Failed to toggle mission status. Changes reverted. Error: $error');
    }
  }
}
