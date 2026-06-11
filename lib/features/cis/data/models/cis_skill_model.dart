import 'package:freezed_annotation/freezed_annotation.dart';

part 'cis_skill_model.freezed.dart';
part 'cis_skill_model.g.dart';

@freezed
class CisSkillModel with _$CisSkillModel {
  const factory CisSkillModel({
    required String id,
    @JsonKey(name: 'skill_name') required String skillName,
    required String category,
    @JsonKey(name: 'market_value') @Default(0) int marketValue,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _CisSkillModel;

  factory CisSkillModel.fromJson(Map<String, dynamic> json) =>
      _$CisSkillModelFromJson(json);
}
