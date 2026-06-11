import 'dart:math';

import '../entities/career_twin_entity.dart';

/// Domain service responsible for computing the career readiness score.
///
/// This engine analyzes a user's [CareerTwinEntity] and produces a score
/// between 0 and 100 indicating how closely their current skills align
/// with the targeted career goals.
class ReadinessEngine {
  /// Calculates a readiness score based on the targeted role/country and skills.
  /// 
  /// For Government / SSC tracks:
  /// - Quant: +30 points
  /// - Reasoning: +30 points
  /// - English: +20 points
  /// - Current Affairs: +20 points
  /// 
  /// For Software Engineering tracks:
  /// - Java: +20 points
  /// - Spring Boot: +20 points
  /// - SQL: +15 points
  /// - DSA: +10 points
  /// 
  /// The returned score will never exceed 100.
  int calculateScore(CareerTwinEntity twin) {
    int score = 0;

    final userSkills = twin.skills.map((s) => s.trim().toLowerCase()).toSet();

    final role = twin.targetRole.toLowerCase();
    final country = twin.targetCountry.toLowerCase();
    
    final isGovernment = role.contains('government') || role.contains('ssc') ||
                         country.contains('government') || country.contains('ssc');

    if (isGovernment) {
      if (userSkills.contains('quant')) score += 30;
      if (userSkills.contains('reasoning')) score += 30;
      if (userSkills.contains('english')) score += 20;
      if (userSkills.contains('current affairs')) score += 20;
    } else {
      if (userSkills.contains('java')) score += 20;
      if (userSkills.contains('spring boot')) score += 20;
      if (userSkills.contains('sql')) score += 15;
      if (userSkills.contains('dsa')) score += 10;
    }

    // Ensure the final score does not exceed 100
    return min(score, 100);
  }
}
