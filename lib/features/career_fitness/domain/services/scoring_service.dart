import '../../../career_twin/data/models/career_twin_model.dart';
import '../../../career_twin/data/models/skill_model.dart';
import '../../../career_twin/data/models/project_model.dart';
import '../../../career_twin/data/models/certificate_model.dart';
import 'dart:math';

/// A pure deterministic service that calculates the Career Fitness score without using AI.
class ScoringService {
  
  /// Calculates the total Career Fitness score out of 100.
  int calculateFitnessScore({
    required CareerTwinModel twin,
    required List<SkillModel> skills,
    required List<ProjectModel> projects,
    required List<CertificateModel> certificates,
  }) {
    int totalScore = 0;

    totalScore += _calculateProfileBaseScore(twin);
    totalScore += _calculateSkillsScore(skills);
    totalScore += _calculateProjectsScore(projects);
    totalScore += _calculateCertificatesScore(certificates);

    return min(totalScore, 100);
  }

  int _calculateProfileBaseScore(CareerTwinModel twin) {
    int score = 0;
    if (twin.targetRole != null && twin.targetRole!.isNotEmpty) score += 5;
    if (twin.currentRole != null && twin.currentRole!.isNotEmpty) score += 5;
    if (twin.targetCountry != null && twin.targetCountry!.isNotEmpty) score += 5;
    // Cap at 15 points for basic profile setup
    return min(score, 15);
  }

  int _calculateSkillsScore(List<SkillModel> skills) {
    int score = 0;
    for (final skill in skills) {
      if (skill.name.trim().isEmpty) continue;
      
      int skillPoints = 5; // Base points per skill
      
      if (skill.isTargetSkill) {
        skillPoints += 5; // Bonus for aligning with target path
      }

      // Add proficiency multipliers if needed
      if (skill.proficiencyLevel != null) {
        final level = skill.proficiencyLevel!.toLowerCase();
        if (level.contains('advanced') || level.contains('expert')) {
          skillPoints += 5;
        } else if (level.contains('intermediate')) {
          skillPoints += 2;
        }
      }

      score += skillPoints;
    }
    // Cap skills at 45 points max
    return min(score, 45);
  }

  int _calculateProjectsScore(List<ProjectModel> projects) {
    int score = 0;
    for (final project in projects) {
      if (project.title.trim().isEmpty) continue;
      
      int projectPoints = 10; // Base points per valid project
      if (project.url != null && project.url!.isNotEmpty) {
        projectPoints += 5; // Bonus for having deployed evidence
      }
      
      score += projectPoints;
    }
    // Cap projects at 25 points max
    return min(score, 25);
  }

  int _calculateCertificatesScore(List<CertificateModel> certificates) {
    int score = 0;
    for (final cert in certificates) {
      if (cert.name.trim().isEmpty) continue;
      score += 10; // Flat 10 points per certificate
    }
    // Cap certificates at 15 points max
    return min(score, 15);
  }
}
