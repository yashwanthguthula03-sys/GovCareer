// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'career_target.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CareerTargetImpl _$$CareerTargetImplFromJson(Map<String, dynamic> json) =>
    _$CareerTargetImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      globalDemandScore: (json['globalDemandScore'] as num).toInt(),
      requiredSkills: (json['requiredSkills'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$$CareerTargetImplToJson(_$CareerTargetImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'globalDemandScore': instance.globalDemandScore,
      'requiredSkills': instance.requiredSkills,
    };
