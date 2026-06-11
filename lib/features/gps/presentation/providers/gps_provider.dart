import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:careeros_mobile/features/career_twin/presentation/providers/career_twin_provider.dart';
import 'package:careeros_mobile/features/missions/presentation/providers/daily_missions_provider.dart';
import 'package:careeros_mobile/features/gps/data/repositories/gps_repository.dart';

part 'gps_provider.g.dart';

class GPSState {
  final double probabilityOfSuccess;
  final String targetRole;
  final String currentStatus;

  GPSState({
    required this.probabilityOfSuccess,
    required this.targetRole,
    required this.currentStatus,
  });
}

@riverpod
class GPSNotifier extends _$GPSNotifier {
  @override
  FutureOr<GPSState?> build() async {
    // 1. Await the Career Twin State
    final twinState = ref.watch(careerTwinNotifierProvider);
    final twin = twinState.value;

    if (twin == null) {
      return null; // Cannot build GPS without a Career Twin profile
    }

    // 2. Await the Daily Missions State
    final missionsState = ref.watch(dailyMissionsNotifierProvider);
    final missions = missionsState.value ?? [];

    // Count how many missions are completed
    final completedMissionsCount = missions.where((m) => m.isCompleted).length;

    // 3. Calculate Probability
    final repo = ref.watch(gpsRepositoryProvider);
    final probability = repo.calculateSuccessProbability(completedMissionsCount);

    return GPSState(
      probabilityOfSuccess: probability,
      targetRole: twin.targetRole ?? 'Unknown Target Role',
      currentStatus: twin.currentStatus ?? 'Unknown Current Status',
    );
  }
}
