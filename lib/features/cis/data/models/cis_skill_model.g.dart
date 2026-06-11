// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cis_skill_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CisSkillModelImpl _$$CisSkillModelImplFromJson(Map<String, dynamic> json) =>
    _$CisSkillModelImpl(
      id: json['id'] as String,
      skillName: json['skill_name'] as String,
      category: json['category'] as String,
      marketValue: (json['market_value'] as num?)?.toInt() ?? 0,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$CisSkillModelImplToJson(_$CisSkillModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'skill_name': instance.skillName,
      'category': instance.category,
      'market_value': instance.marketValue,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
