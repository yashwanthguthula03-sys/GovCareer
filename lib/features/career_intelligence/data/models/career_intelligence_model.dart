import 'package:isar/isar.dart';

part 'career_intelligence_model.g.dart';

@collection
class CareerIntelligence {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  late String careerId;

  late String title;
  late String layer; 
  late String summary;

  // 1. Market Intelligence
  late MarketIntelligence marketIntelligence;

  // 2. Career Readiness Engine
  late ReadinessEngine readinessEngine;

  // 3. Reality Intelligence (Hard Truths)
  late List<String> hardTruths;

  // 4. Competency Matrix
  late List<CompetencyNode> competencyMatrix;

  // 5. Progression Intelligence
  late List<CareerProgressionNode> progressionTimeline;

  // 6. Career DNA Profile mapping
  late CareerDnaProfile idealDnaProfile;
}

@embedded
class MarketIntelligence {
  late int demandScore;
  late int competitionScore;
  late int aiRiskScore;
  late int remoteAvailabilityScore;
  late int salaryPotentialScore;
  late int stabilityScore;
  
  // Regional Outlook (e.g., India: "High Demand", USA: "Moderate")
  late List<RegionalOutlook> regionalOutlooks;
}

@embedded
class RegionalOutlook {
  late String region;
  late String outlookStatus;
}

@embedded
class ReadinessEngine {
  late int knowledgeScore;
  late int projectsScore;
  late int problemSolvingScore;
  late int toolsScore;
  late int industryAwarenessScore;
  late int communicationScore;

  // Calculated property (Isar ignores getters)
  int get overallScore => ((knowledgeScore + projectsScore + problemSolvingScore + toolsScore + industryAwarenessScore + communicationScore) / 6).round();
}

@embedded
class CompetencyNode {
  late String skillName;
  late int currentLevel; // 0-100
  late int targetLevel; // 0-100
  late String importance; // High, Medium, Low
  late double impactOnReadiness; // e.g., 8.0 for 8%
}

@embedded
class CareerProgressionNode {
  late String roleTitle;
  late int completionPercentage; // 0-100
  late List<String> requiredSkills;
  late List<String> completedSkills;
  late List<String> missingSkills;
  late String estimatedTime;
}

@embedded
class CareerDnaProfile {
  late int builder;
  late int analytical;
  late int creative;
  late int leadership;
  late int research;
  late int communication;
  late int execution;
}
