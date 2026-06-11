import 'package:freezed_annotation/freezed_annotation.dart';

part 'cis_career_model.freezed.dart';
part 'cis_career_model.g.dart';

@freezed
class CisCareerModel with _$CisCareerModel {
  const factory CisCareerModel({
    required String id,
    @JsonKey(name: 'career_name') required String careerName,
    required String category,
    @JsonKey(name: 'difficulty_score') @Default(0) int difficultyScore,
    @JsonKey(name: 'competition_score') @Default(0) int competitionScore,
    @JsonKey(name: 'demand_score') @Default(0) int demandScore,
    @JsonKey(name: 'stability_score') @Default(0) int stabilityScore,
    @JsonKey(name: 'ai_impact_score') @Default(0) int aiImpactScore,
    @JsonKey(name: 'ground_reality') String? groundReality,
    String? misconceptions,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _CisCareerModel;

  factory CisCareerModel.fromJson(Map<String, dynamic> json) =>
      _$CisCareerModelFromJson(json);
}
