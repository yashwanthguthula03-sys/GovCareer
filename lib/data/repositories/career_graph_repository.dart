import 'package:careeros_mobile/domain/models/career_target.dart';
import 'package:careeros_mobile/domain/models/user_skill_node.dart';
import 'package:careeros_mobile/domain/models/project_evidence.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Provider for DI
final careerGraphRepositoryProvider = Provider<CareerGraphRepository>((ref) {
  // We'll return a Mock initially until the Supabase auth is fully hooked up.
  // The PRD requests a Concrete version linking to Supabase.
  return MockCareerGraphRepository(); 
});

abstract class CareerGraphRepository {
  Future<List<UserSkillNode>> fetchUserSkillNodes(String userId);
  Future<CareerTarget> fetchCareerTargetRequirements(String targetId);
  Future<List<ProjectEvidence>> fetchUserProjectEvidence(String userId);
  Future<void> updateSkillConfidence(String skillId, ConfidenceLevel newLevel);
}

// Mock Implementation for immediate UI testing per architecture standards
class MockCareerGraphRepository implements CareerGraphRepository {
  @override
  Future<CareerTarget> fetchCareerTargetRequirements(String targetId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return const CareerTarget(
      id: 'tgt_1',
      title: 'Backend Engineer',
      globalDemandScore: 89,
      requiredSkills: ['java', 'spring', 'docker', 'aws'],
    );
  }

  @override
  Future<List<ProjectEvidence>> fetchUserProjectEvidence(String userId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      const ProjectEvidence(id: 'p1', projectName: 'E-commerce API', skillsUtilized: ['java', 'spring'], impactScore: 65),
    ];
  }

  @override
  Future<List<UserSkillNode>> fetchUserSkillNodes(String userId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      const UserSkillNode(id: 's1', skillName: 'Java', completionPercentage: 80, validationSource: ValidationSource.assessment, confidenceLevel: ConfidenceLevel.high),
      const UserSkillNode(id: 's2', skillName: 'Spring Boot', completionPercentage: 30, validationSource: ValidationSource.github, confidenceLevel: ConfidenceLevel.medium),
      const UserSkillNode(id: 's3', skillName: 'Docker', completionPercentage: 10, validationSource: ValidationSource.selfTaught, confidenceLevel: ConfidenceLevel.low),
    ];
  }

  @override
  Future<void> updateSkillConfidence(String skillId, ConfidenceLevel newLevel) async {
    // Mock update
  }
}
