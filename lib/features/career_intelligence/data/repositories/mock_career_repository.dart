import 'package:careeros_mobile/services/database_service.dart';
import 'package:careeros_mobile/features/career_intelligence/data/models/career_intelligence_model.dart';
import 'package:isar/isar.dart';

class MockCareerRepository {
  static Future<void> seedDatabase() async {
    final isar = DatabaseService.instance;

    // Clear existing data due to schema overhaul
    await isar.writeTxn(() async {
      await isar.careerIntelligences.clear();
    });

    final backendEngineer = CareerIntelligence()
      ..careerId = "tech_backend_engineer"
      ..title = "Backend Engineer"
      ..layer = "Technology Intelligence"
      ..summary = "Architects, builds, and maintains the server-side logic, databases, and APIs that power modern applications."
      ..marketIntelligence = (MarketIntelligence()
        ..demandScore = 89
        ..competitionScore = 78
        ..aiRiskScore = 35
        ..remoteAvailabilityScore = 72
        ..salaryPotentialScore = 85
        ..stabilityScore = 90
        ..regionalOutlooks = [
          RegionalOutlook()..region = "India"..outlookStatus = "High Demand",
          RegionalOutlook()..region = "USA"..outlookStatus = "Stable",
          RegionalOutlook()..region = "Europe"..outlookStatus = "Growing",
          RegionalOutlook()..region = "Remote"..outlookStatus = "Highly Competitive",
        ]
      )
      ..readinessEngine = (ReadinessEngine()
        ..knowledgeScore = 55
        ..projectsScore = 10
        ..problemSolvingScore = 40
        ..toolsScore = 20
        ..industryAwarenessScore = 30
        ..communicationScore = 40
      )
      ..hardTruths = [
        "Most backend engineers spend more time debugging than coding.",
        "Learning Docker without deployment experience is useless.",
        "System Design matters only after fundamentals.",
        "The first job is the hardest milestone."
      ]
      ..competencyMatrix = [
        CompetencyNode()
          ..skillName = "Java"
          ..currentLevel = 80
          ..targetLevel = 100
          ..importance = "High"
          ..impactOnReadiness = 5.0,
        CompetencyNode()
          ..skillName = "Spring Boot"
          ..currentLevel = 30
          ..targetLevel = 80
          ..importance = "High"
          ..impactOnReadiness = 12.0,
        CompetencyNode()
          ..skillName = "Docker"
          ..currentLevel = 0
          ..targetLevel = 60
          ..importance = "Medium"
          ..impactOnReadiness = 8.0,
        CompetencyNode()
          ..skillName = "AWS"
          ..currentLevel = 0
          ..targetLevel = 50
          ..importance = "High"
          ..impactOnReadiness = 15.0,
        CompetencyNode()
          ..skillName = "System Design"
          ..currentLevel = 0
          ..targetLevel = 40
          ..importance = "Medium"
          ..impactOnReadiness = 10.0,
      ]
      ..progressionTimeline = [
        CareerProgressionNode()
          ..roleTitle = "Junior Backend Engineer"
          ..completionPercentage = 100
          ..requiredSkills = ["Java", "SQL", "Git"]
          ..completedSkills = ["Java", "SQL", "Git"]
          ..missingSkills = []
          ..estimatedTime = "Completed",
        CareerProgressionNode()
          ..roleTitle = "Backend Engineer"
          ..completionPercentage = 42
          ..requiredSkills = ["Spring Boot", "Docker", "AWS", "CI/CD"]
          ..completedSkills = ["Spring Boot (Basics)"]
          ..missingSkills = ["Docker", "AWS", "CI/CD Pipeline"]
          ..estimatedTime = "9 Months",
        CareerProgressionNode()
          ..roleTitle = "Senior Backend Engineer"
          ..completionPercentage = 5
          ..requiredSkills = ["System Architecture", "Kubernetes", "Distributed Systems"]
          ..completedSkills = []
          ..missingSkills = ["System Architecture", "Kubernetes", "Distributed Systems"]
          ..estimatedTime = "3-5 Years",
      ]
      ..idealDnaProfile = (CareerDnaProfile()
        ..builder = 85
        ..analytical = 92
        ..creative = 40
        ..leadership = 60
        ..research = 70
        ..communication = 50
        ..execution = 90
      );

    await isar.writeTxn(() async {
      await isar.careerIntelligences.put(backendEngineer);
    });
  }
}
