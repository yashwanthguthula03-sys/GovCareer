// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cis_career_skill_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CisCareerSkillModelImpl _$$CisCareerSkillModelImplFromJson(
        Map<String, dynamic> json) =>
    _$CisCareerSkillModelImpl(
      careerId: json['career_id'] as String,
      skillId: json['skill_id'] as String,
      importanceWeight: (json['importance_weight'] as num?)?.toInt() ?? 5,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$CisCareerSkillModelImplToJson(
        _$CisCareerSkillModelImpl instance) =>
    <String, dynamic>{
      'career_id': instance.careerId,
      'skill_id': instance.skillId,
      'importance_weight': instance.importanceWeight,
      'created_at': instance.createdAt?.toIso8601String(),
    };
