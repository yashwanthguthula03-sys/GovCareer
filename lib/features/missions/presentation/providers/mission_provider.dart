import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/missions_repository.dart';
import '../../data/models/mission_model.dart';
import '../../data/models/user_mission_model.dart';
import '../../../career_fitness/presentation/providers/fitness_engine_provider.dart';
import '../../../career_twin/presentation/providers/career_twin_form_provider.dart';
import 'package:uuid/uuid.dart';

// Unified UI model for a Mission
class MissionItem {
  final MissionModel mission;
  final UserMissionModel userMission;

  MissionItem({required this.mission, required this.userMission});

  bool get isCompleted => userMission.status == 'COMPLETED';

  MissionItem copyWith({MissionModel? mission, UserMissionModel? userMission}) {
    return MissionItem(
      mission: mission ?? this.mission,
      userMission: userMission ?? this.userMission,
    );
  }
}

class MissionController extends StateNotifier<AsyncValue<List<MissionItem>>> {
  final MissionsRepository _repository;
  final String _userId;
  final Ref _ref;

  MissionController(this._repository, this._userId, this._ref) : super(const AsyncLoading()) {
    _loadMissions();
  }

  Future<void> _loadMissions() async {
    try {
      // 1. Fetch from repository
      // final missions = await _repository.getAvailableMissions('Software Engineering');
      // final userMissions = await _repository.getUserMissions(_userId);
      
      // For local testing & UX flow, we inject 3 default mock missions.
      // Once Supabase is seeded, replace this with the real fetch above.
      await Future.delayed(const Duration(milliseconds: 500)); // simulate network

      final mockData = [
        MissionItem(
          mission: const MissionModel(id: 'm1', title: 'Complete 1 LeetCode Medium', pointsReward: 10),
          userMission: UserMissionModel(id: Uuid().v4(), userId: _userId, missionId: 'm1', status: 'PENDING'),
        ),
        MissionItem(
          mission: const MissionModel(id: 'm2', title: 'Review System Design Concepts', pointsReward: 15),
          userMission: UserMissionModel(id: Uuid().v4(), userId: _userId, missionId: 'm2', status: 'PENDING'),
        ),
        MissionItem(
          mission: const MissionModel(id: 'm3', title: 'Update Resume with new project', pointsReward: 20),
          userMission: UserMissionModel(id: Uuid().v4(), userId: _userId, missionId: 'm3', status: 'PENDING'),
        ),
      ];

      state = AsyncData(mockData);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> completeMission(String userMissionId) async {
    if (!state.hasValue) return;

    final currentMissions = state.value!;
    final index = currentMissions.indexWhere((m) => m.userMission.id == userMissionId);
    
    if (index == -1 || currentMissions[index].isCompleted) return;

    // Optimistic UI update
    final updatedMissions = List<MissionItem>.from(currentMissions);
    updatedMissions[index] = updatedMissions[index].copyWith(
      userMission: updatedMissions[index].userMission.copyWith(status: 'COMPLETED', completedAt: DateTime.now()),
    );
    state = AsyncData(updatedMissions);

    try {
      // 1. Save completion to Supabase via repository
      // await _repository.assignMission(updatedMissions[index].userMission);
      
      // 2. CROSS-ENGINE SYNC: Trigger CareerFitnessEngine recalculation!
      await _ref.read(fitnessSyncControllerProvider.notifier).syncFitness();

    } catch (e) {
      // Rollback on failure
      state = AsyncData(currentMissions);
      // Ideally show a snackbar via an event bus or context extension
    }
  }
}

final missionControllerProvider = StateNotifierProvider<MissionController, AsyncValue<List<MissionItem>>>((ref) {
  final repo = ref.watch(missionsRepositoryProvider);
  final userId = ref.watch(currentUserIdProvider);
  return MissionController(repo, userId, ref);
});
