import 'package:careeros_mobile/features/career_twin/domain/entities/career_twin_entity.dart';

class MissionGenerator {
  List<String> generateDailyMissions(CareerTwinEntity twin) {
    final List<String> missions = [];
    
    final role = twin.targetRole.toLowerCase();
    final country = twin.targetCountry.toLowerCase();
    
    final isGovernment = role.contains('government') || role.contains('ssc') ||
                         country.contains('government') || country.contains('ssc');

    final userSkills = twin.skills.map((s) => s.toLowerCase()).toSet();

    if (isGovernment) {
      if (!userSkills.contains('current affairs')) {
        missions.add('Read 10 pages of the monthly current affairs digest');
      }
      if (!userSkills.contains('quant')) {
        missions.add('Complete 20 PYQ Algebra questions');
      }
      if (!userSkills.contains('reasoning')) {
        missions.add('Solve 30 syllogism and blood relation puzzles');
      }
      if (!userSkills.contains('english')) {
        missions.add('Take a 20-minute mock test for vocabulary and grammar');
      }
      
      // Fallback missions to guarantee we hit exactly 3
      if (missions.length < 3) missions.add('Review your weak areas from the latest mock test');
      if (missions.length < 3) missions.add('Revise the latest current affairs weekly digest');
      if (missions.length < 3) missions.add('Take a full-length mock exam');
    } else {
      if (!userSkills.contains('docker')) {
        missions.add('Containerize a basic Spring Boot API');
      }
      if (!userSkills.contains('java')) {
        missions.add('Complete 5 LeetCode problems using Java Streams');
      }
      if (!userSkills.contains('spring boot')) {
        missions.add('Build a basic REST API with Spring Boot and JPA');
      }
      if (!userSkills.contains('sql')) {
        missions.add('Optimize a complex JOIN query in PostgreSQL');
      }
      if (!userSkills.contains('dsa')) {
        missions.add('Solve 2 medium level dynamic programming questions');
      }
      if (!userSkills.contains('system design')) {
        missions.add('Design a scalable rate limiter architecture');
      }
      
      // Fallback missions to guarantee we hit exactly 3
      if (missions.length < 3) missions.add('Update your GitHub README with your latest project details');
      if (missions.length < 3) missions.add('Review an open source PR on GitHub');
      if (missions.length < 3) missions.add('Read an engineering blog post about distributed systems');
    }

    return missions.take(3).toList();
  }
}
