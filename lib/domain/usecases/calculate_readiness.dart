import 'dart:math';
import 'package:careeros_mobile/domain/entities/skill_progress.dart';

class ReadinessSubScores {
  final int technical;
  final int projects;
  final int problemSolving;
  final int deployment;
  final int industry;

  ReadinessSubScores({
    required this.technical,
    required this.projects,
    required this.problemSolving,
    required this.deployment,
    required this.industry,
  });

  int get aggregateScore {
    return ((technical * 0.4) +
            (projects * 0.25) +
            (problemSolving * 0.15) +
            (deployment * 0.1) +
            (industry * 0.1))
        .round()
        .clamp(0, 100);
  }
}

class CalculateReadinessUseCase {
  /// Mathematically derives the readiness score based on a user's validated skills.
  ReadinessSubScores execute(List<SkillProgress> skills) {
    if (skills.isEmpty) {
      return ReadinessSubScores(
        technical: 0,
        projects: 0,
        problemSolving: 0,
        deployment: 0,
        industry: 0,
      );
    }

    // A real implementation would categorize skills and validate sources.
    // For now, we simulate the breakdown based on the average completion.
    
    double totalCompletion = 0;
    for (var s in skills) {
      totalCompletion += s.completionPercentage;
    }
    int average = (totalCompletion / skills.length).round();

    return ReadinessSubScores(
      technical: min(100, average + 5),
      projects: min(100, (average * 0.8).round()),
      problemSolving: min(100, average),
      deployment: min(100, (average * 0.6).round()),
      industry: min(100, (average * 1.2).round()),
    );
  }
}
