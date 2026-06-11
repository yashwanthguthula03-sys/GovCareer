// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'readiness_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ReadinessProfileImpl _$$ReadinessProfileImplFromJson(
        Map<String, dynamic> json) =>
    _$ReadinessProfileImpl(
      technicalScore: (json['technicalScore'] as num).toInt(),
      projectScore: (json['projectScore'] as num).toInt(),
      problemSolvingScore: (json['problemSolvingScore'] as num).toInt(),
      deploymentScore: (json['deploymentScore'] as num).toInt(),
      communicationScore: (json['communicationScore'] as num).toInt(),
      industryScore: (json['industryScore'] as num).toInt(),
    );

Map<String, dynamic> _$$ReadinessProfileImplToJson(
        _$ReadinessProfileImpl instance) =>
    <String, dynamic>{
      'technicalScore': instance.technicalScore,
      'projectScore': instance.projectScore,
      'problemSolvingScore': instance.problemSolvingScore,
      'deploymentScore': instance.deploymentScore,
      'communicationScore': instance.communicationScore,
      'industryScore': instance.industryScore,
    };
