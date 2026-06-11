// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_evidence.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProjectEvidenceImpl _$$ProjectEvidenceImplFromJson(
        Map<String, dynamic> json) =>
    _$ProjectEvidenceImpl(
      id: json['id'] as String,
      projectName: json['projectName'] as String,
      skillsUtilized: (json['skillsUtilized'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      impactScore: (json['impactScore'] as num).toInt(),
    );

Map<String, dynamic> _$$ProjectEvidenceImplToJson(
        _$ProjectEvidenceImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'projectName': instance.projectName,
      'skillsUtilized': instance.skillsUtilized,
      'impactScore': instance.impactScore,
    };
