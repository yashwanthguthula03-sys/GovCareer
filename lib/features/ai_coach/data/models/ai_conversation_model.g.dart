// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_conversation_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AiConversationModelImpl _$$AiConversationModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AiConversationModelImpl(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      role: json['role'] as String,
      message: json['message'] as String,
      tokensUsed: (json['tokens_used'] as num?)?.toInt() ?? 0,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$AiConversationModelImplToJson(
        _$AiConversationModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'role': instance.role,
      'message': instance.message,
      'tokens_used': instance.tokensUsed,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
