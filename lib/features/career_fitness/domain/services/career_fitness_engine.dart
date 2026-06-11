import 'package:uuid/uuid.dart';
import '../../data/models/career_fitness_model.dart';
import '../../data/models/career_momentum_model.dart';
import '../../data/repositories/career_fitness_repository.dart';
import '../../../career_twin/data/repositories/career_twin_repository.dart';
import 'scoring_service.dart';

class CareerFitnessEngineException implements Exception {
  final String message;
  CareerFitnessEngineException(this.message);
  @override
  String toString() => 'CareerFitnessEngineException: $message';
}

/// Orchestrates the deterministic synchronization of Career Fitness scores
/// by tying together the twin data, the math logic, and Supabase.
class CareerFitnessEngine {
  final CareerTwinRepository _twinRepository;
  final CareerFitnessRepository _fitnessRepository;
  final ScoringService _scoringService;

  CareerFitnessEngine(
    this._twinRepository,
    this._fitnessRepository,
    this._scoringService,
  );

  /// Executes the full scoring pipeline for a given user.
  Future<void> syncFitnessForUser(String userId) async {
    try {
      // 1. Fetch all raw data from Supabase
      final twin = await _twinRepository.getCareerTwin(userId);
      if (twin == null) {
        throw CareerFitnessEngineException('No CareerTwin found for user. Cannot calculate fitness.');
      }

      final skills = await _twinRepository.getSkills(userId);
      final projects = await _twinRepository.getProjects(userId);
      final certificates = await _twinRepository.getCertificates(userId);

      // 2. Compute the deterministic score
      final newScore = _scoringService.calculateFitnessScore(
        twin: twin,
        skills: skills,
        projects: projects,
        certificates: certificates,
      );

      // 3. Fetch existing fitness record to calculate deltas
      final existingFitness = await _fitnessRepository.getCareerFitness(userId);
      final oldScore = existingFitness?.totalScore ?? 0;
      final delta = newScore - oldScore;

      // 4. Build updated Fitness Model
      final updatedFitness = CareerFitnessModel(
        id: existingFitness?.id ?? Uuid().v4(),
        userId: userId,
        totalScore: newScore,
        lastCalculatedAt: DateTime.now(),
      );

      // 5. Update Momentum/History
      final existingMomentum = await _fitnessRepository.getCareerMomentum(userId);
      
      int newStreak = existingMomentum?.streakDays ?? 0;
      // Basic streak logic: If the score increased, bump the streak.
      // (In production, this might check if the update happened on consecutive days)
      if (delta > 0) {
        newStreak += 1;
      } else if (delta < 0) {
        newStreak = 0; // Lost momentum
      }

      final updatedMomentum = CareerMomentumModel(
        id: existingMomentum?.id ?? Uuid().v4(),
        userId: userId,
        weeklyDelta: delta.toInt(),
        streakDays: newStreak,
      );

      // 6. Push results back to Supabase
      await _fitnessRepository.upsertCareerFitness(updatedFitness);
      await _fitnessRepository.upsertCareerMomentum(updatedMomentum);
      
    } catch (e) {
      throw CareerFitnessEngineException('Engine Sync Failed: $e');
    }
  }
}
