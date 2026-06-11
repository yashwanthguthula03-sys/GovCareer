import 'dart:math' as math;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/career_twin_entity.dart';
import '../../domain/services/readiness_engine.dart';

/// Provider for the [ReadinessEngine] domain service.
final readinessEngineProvider = Provider<ReadinessEngine>((ref) {
  return ReadinessEngine();
});

/// Global provider exposing the [CareerTwinController] and its state.
final careerTwinControllerProvider =
    NotifierProvider<CareerTwinController, CareerTwinEntity>(() {
  return CareerTwinController();
});

/// State controller responsible for managing the user's Career Twin profile.
/// 
/// Interacts with the [ReadinessEngine] to recalculate the readiness score
/// whenever the profile (e.g., skills) changes.
class CareerTwinController extends Notifier<CareerTwinEntity> {
  late ReadinessEngine _readinessEngine;

  @override
  CareerTwinEntity build() {
    _readinessEngine = ref.watch(readinessEngineProvider);

    final initialState = const CareerTwinEntity(
      id: 'default-twin-001',
      userId: 'user-123',
      currentRole: 'Developer', // Placeholder current role
      targetRole: 'Software Engineer',
      targetCountry: 'Germany/Japan',
      skills: ['Java', 'Spring Boot', 'SQL', 'DSA'],
      careerScore: 0,
    );

    // Calculate the initial score based on the default skills
    final initialScore = _readinessEngine.calculateScore(initialState);
    
    return initialState.copyWith(careerScore: initialScore);
  }

  /// Adds a new skill to the entity's list, calculates the new score, 
  /// and updates the state.
  void addSkill(String skill) {
    // Prevent adding duplicates (case-insensitive check)
    final isDuplicate = state.skills
        .any((s) => s.toLowerCase() == skill.toLowerCase());
    if (isDuplicate) return;

    final oldBaseScore = _readinessEngine.calculateScore(state);
    final accumulatedPoints = state.careerScore - oldBaseScore;

    // Add the new skill
    final updatedSkills = List<String>.from(state.skills)..add(skill);
    var updatedTwin = state.copyWith(skills: updatedSkills);

    // Calculate the new readiness score
    final newBaseScore = _readinessEngine.calculateScore(updatedTwin);
    final finalScore = math.min(newBaseScore + accumulatedPoints, 100);

    // Update the Riverpod state
    state = updatedTwin.copyWith(careerScore: finalScore);
  }

  void completeMission() {
    final CareerTwinEntity? current = state;
    if (current == null) return;

    final updated = current.copyWith(
      careerScore: math.min(current.careerScore + 2, 100),
    );

    state = updated;
  }

  void switchTrack(String trackType) {
    if (trackType == 'GOVERNMENT') {
      state = state.copyWith(
        targetRole: 'SSC CGL / Banking',
        targetCountry: 'Central Government',
        skills: ['Quant', 'Reasoning', 'English'],
        careerScore: _readinessEngine.calculateScore(state.copyWith(skills: ['Quant', 'Reasoning', 'English'])),
      );
    } else {
      state = state.copyWith(
        targetRole: 'Software Engineer',
        targetCountry: 'Germany/Japan',
        skills: ['Java', 'Spring Boot', 'SQL', 'DSA'],
        careerScore: _readinessEngine.calculateScore(state.copyWith(skills: ['Java', 'Spring Boot', 'SQL', 'DSA'])),
      );
    }
  }
}
