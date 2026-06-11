import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:careeros_mobile/domain/models/readiness_profile.dart';
import 'package:careeros_mobile/data/repositories/career_graph_repository.dart';

part 'readiness_engine_provider.g.dart';

@riverpod
class ReadinessEngine extends _$ReadinessEngine {
  @override
  Future<ReadinessProfile> build() async {
    // 1. Fetch data graph from repository
    final repo = ref.read(careerGraphRepositoryProvider);
    final userId = 'current_user_123'; // Mock user ID for now

    final skills = await repo.fetchUserSkillNodes(userId);
    final projects = await repo.fetchUserProjectEvidence(userId);

    // 2. Mathematically derive the sub-scores
    
    // Technical Score (Average of skill completion percentages)
    double totalSkillCompletion = 0;
    for (var skill in skills) {
      totalSkillCompletion += skill.completionPercentage;
    }
    final int technical = skills.isEmpty ? 0 : (totalSkillCompletion / skills.length).round();

    // Project Score (Aggregate impact scores, capped at 100)
    int totalProjectImpact = 0;
    for (var project in projects) {
      totalProjectImpact += project.impactScore;
    }
    final int projectScore = (totalProjectImpact).clamp(0, 100);

    // Mock calculations for soft metrics until full DB schema is implemented
    final int problemSolving = technical > 40 ? 45 : 20; 
    final int deployment = projectScore > 50 ? 30 : 10;
    final int communication = 60;
    final int industry = 55;

    // 3. Return the fully formed composite ReadinessProfile.
    // The `.totalScore` getter will handle the 30/25/15/10/10/10 weighting algorithm automatically.
    return ReadinessProfile(
      technicalScore: technical,
      projectScore: projectScore,
      problemSolvingScore: problemSolving,
      deploymentScore: deployment,
      communicationScore: communication,
      industryScore: industry,
    );
  }
}
