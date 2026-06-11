import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../career_twin/data/repositories/career_twin_repository.dart';
import '../../data/repositories/career_fitness_repository.dart';
import '../../domain/services/scoring_service.dart';
import '../../domain/services/career_fitness_engine.dart';
import '../../../career_twin/presentation/providers/career_twin_form_provider.dart';
import 'package:careeros_mobile/features/career_fitness/data/models/career_fitness_model.dart';
import 'package:careeros_mobile/features/career_fitness/data/models/career_momentum_model.dart';

// ─── PROVIDERS ────────────────────────────────────────────────────────────

/// Provides a singleton of the ScoringService
final scoringServiceProvider = Provider<ScoringService>((ref) {
  return ScoringService();
});

/// Provides the orchestrated CareerFitnessEngine instance
final careerFitnessEngineProvider = Provider<CareerFitnessEngine>((ref) {
  final twinRepo = ref.watch(careerTwinRepositoryProvider);
  final fitnessRepo = ref.watch(careerFitnessRepositoryProvider);
  final scoringService = ref.watch(scoringServiceProvider);

  return CareerFitnessEngine(twinRepo, fitnessRepo, scoringService);
});

/// Fetches the user's current Career Fitness score
final currentFitnessProvider = FutureProvider<CareerFitnessModel?>((ref) {
  final userId = ref.watch(currentUserIdProvider);
  return ref.watch(careerFitnessRepositoryProvider).getCareerFitness(userId);
});

/// Fetches the user's current Momentum
final currentMomentumProvider = FutureProvider<CareerMomentumModel?>((ref) {
  final userId = ref.watch(currentUserIdProvider);
  return ref.watch(careerFitnessRepositoryProvider).getCareerMomentum(userId);
});

// ─── CONTROLLER ───────────────────────────────────────────────────────────

/// Allows the UI to trigger a manual fitness calculation sync
class FitnessSyncController extends StateNotifier<AsyncValue<void>> {
  FitnessSyncController(this._engine, this._userId) : super(const AsyncData(null));

  final CareerFitnessEngine _engine;
  final String _userId;

  Future<void> syncFitness() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _engine.syncFitnessForUser(_userId));
  }
}

final fitnessSyncControllerProvider = StateNotifierProvider<FitnessSyncController, AsyncValue<void>>((ref) {
  final engine = ref.watch(careerFitnessEngineProvider);
  final userId = ref.watch(currentUserIdProvider);
  return FitnessSyncController(engine, userId);
});
