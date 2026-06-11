import 'package:freezed_annotation/freezed_annotation.dart';

part 'cis_career_skill_model.freezed.dart';
part 'cis_career_skill_model.g.dart';

@freezed
class CisCareerSkillModel with _$CisCareerSkillModel {
  const factory CisCareerSkillModel({
    @JsonKey(name: 'career_id') required String careerId,
    @JsonKey(name: 'skill_id') required String skillId,
    @JsonKey(name: 'importance_weight') @Default(5) int importanceWeight,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  }) = _CisCareerSkillModel;

  factory CisCareerSkillModel.fromJson(Map<String, dynamic> json) =>
      _$CisCareerSkillModelFromJson(json);
}
