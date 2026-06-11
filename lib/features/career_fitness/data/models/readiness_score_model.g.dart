// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'readiness_score_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ReadinessScoreModelImpl _$$ReadinessScoreModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ReadinessScoreModelImpl(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      trackType: json['track_type'] as String,
      score: (json['score'] as num?)?.toInt() ?? 0,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$ReadinessScoreModelImplToJson(
        _$ReadinessScoreModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'track_type': instance.trackType,
      'score': instance.score,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
