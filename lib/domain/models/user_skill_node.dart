import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_skill_node.freezed.dart';
part 'user_skill_node.g.dart';

enum ValidationSource { selfTaught, project, github, assessment }
enum ConfidenceLevel { high, medium, low }

@freezed
class UserSkillNode with _$UserSkillNode {
  const factory UserSkillNode({
    required String id,
    required String skillName,
    required int completionPercentage,
    required ValidationSource validationSource,
    required ConfidenceLevel confidenceLevel,
  }) = _UserSkillNode;

  factory UserSkillNode.fromJson(Map<String, dynamic> json) => _$UserSkillNodeFromJson(json);
}
