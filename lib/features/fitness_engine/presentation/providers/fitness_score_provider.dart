import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:careeros_mobile/features/auth/presentation/providers/auth_provider.dart';
import 'package:careeros_mobile/features/fitness_engine/data/models/fitness_score_model.dart';
import 'package:careeros_mobile/features/fitness_engine/data/repositories/fitness_repository.dart';

part 'fitness_score_provider.g.dart';

@riverpod
class FitnessScoreNotifier extends _$FitnessScoreNotifier {
  @override
  FutureOr<FitnessScore?> build() async {
    // 1. Get the current authenticated user ID
    final authState = ref.watch(authNotifierProvider);
    final userId = authState.value?.id;

    if (userId == null) {
      // If no user is logged in, return null
      return null;
    }

    // 2. Fetch the user's fitness score
    try {
      final repo = ref.watch(fitnessRepositoryProvider);
      final score = await repo.fetchUserScore(userId);
      return score;
    } catch (e, stackTrace) {
      // Cleanly handle any repository exceptions or timeouts
      // Riverpod will automatically catch this and yield an AsyncError state to the UI
      throw Exception('Failed to load fitness score: $e');
    }
  }
}
