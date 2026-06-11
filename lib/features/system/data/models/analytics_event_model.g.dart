// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analytics_event_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AnalyticsEventModelImpl _$$AnalyticsEventModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AnalyticsEventModelImpl(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      eventName: json['event_name'] as String,
      metadata: json['metadata'] as Map<String, dynamic>?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$AnalyticsEventModelImplToJson(
        _$AnalyticsEventModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'event_name': instance.eventName,
      'metadata': instance.metadata,
      'created_at': instance.createdAt?.toIso8601String(),
    };
