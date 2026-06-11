// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_mission_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserMissionModelImpl _$$UserMissionModelImplFromJson(
        Map<String, dynamic> json) =>
    _$UserMissionModelImpl(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      missionId: json['mission_id'] as String,
      status: json['status'] as String? ?? 'PENDING',
      completedAt: json['completed_at'] == null
          ? null
          : DateTime.parse(json['completed_at'] as String),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$UserMissionModelImplToJson(
        _$UserMissionModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'mission_id': instance.missionId,
      'status': instance.status,
      'completed_at': instance.completedAt?.toIso8601String(),
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
