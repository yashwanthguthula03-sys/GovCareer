// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_skill_node.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserSkillNodeImpl _$$UserSkillNodeImplFromJson(Map<String, dynamic> json) =>
    _$UserSkillNodeImpl(
      id: json['id'] as String,
      skillName: json['skillName'] as String,
      completionPercentage: (json['completionPercentage'] as num).toInt(),
      validationSource:
          $enumDecode(_$ValidationSourceEnumMap, json['validationSource']),
      confidenceLevel:
          $enumDecode(_$ConfidenceLevelEnumMap, json['confidenceLevel']),
    );

Map<String, dynamic> _$$UserSkillNodeImplToJson(_$UserSkillNodeImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'skillName': instance.skillName,
      'completionPercentage': instance.completionPercentage,
      'validationSource': _$ValidationSourceEnumMap[instance.validationSource]!,
      'confidenceLevel': _$ConfidenceLevelEnumMap[instance.confidenceLevel]!,
    };

const _$ValidationSourceEnumMap = {
  ValidationSource.selfTaught: 'selfTaught',
  ValidationSource.project: 'project',
  ValidationSource.github: 'github',
  ValidationSource.assessment: 'assessment',
};

const _$ConfidenceLevelEnumMap = {
  ConfidenceLevel.high: 'high',
  ConfidenceLevel.medium: 'medium',
  ConfidenceLevel.low: 'low',
};
