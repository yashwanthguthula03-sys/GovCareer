// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_memory_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AiMemoryModelImpl _$$AiMemoryModelImplFromJson(Map<String, dynamic> json) =>
    _$AiMemoryModelImpl(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      key: json['key'] as String,
      value: json['value'] as Map<String, dynamic>?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$AiMemoryModelImplToJson(_$AiMemoryModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'key': instance.key,
      'value': instance.value,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
