// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cis_career_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CisCareerModelImpl _$$CisCareerModelImplFromJson(Map<String, dynamic> json) =>
    _$CisCareerModelImpl(
      id: json['id'] as String,
      careerName: json['career_name'] as String,
      category: json['category'] as String,
      difficultyScore: (json['difficulty_score'] as num?)?.toInt() ?? 0,
      competitionScore: (json['competition_score'] as num?)?.toInt() ?? 0,
      demandScore: (json['demand_score'] as num?)?.toInt() ?? 0,
      stabilityScore: (json['stability_score'] as num?)?.toInt() ?? 0,
      aiImpactScore: (json['ai_impact_score'] as num?)?.toInt() ?? 0,
      groundReality: json['ground_reality'] as String?,
      misconceptions: json['misconceptions'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$CisCareerModelImplToJson(
        _$CisCareerModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'career_name': instance.careerName,
      'category': instance.category,
      'difficulty_score': instance.difficultyScore,
      'competition_score': instance.competitionScore,
      'demand_score': instance.demandScore,
      'stability_score': instance.stabilityScore,
      'ai_impact_score': instance.aiImpactScore,
      'ground_reality': instance.groundReality,
      'misconceptions': instance.misconceptions,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
