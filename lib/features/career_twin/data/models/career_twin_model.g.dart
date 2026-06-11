// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'career_twin_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CareerTwinImpl _$$CareerTwinImplFromJson(Map<String, dynamic> json) =>
    _$CareerTwinImpl(
      userId: json['user_id'] as String,
      targetRole: json['target_role'] as String?,
      targetCountry: json['target_country'] as String?,
      currentStatus: json['current_status'] as String?,
    );

Map<String, dynamic> _$$CareerTwinImplToJson(_$CareerTwinImpl instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'target_role': instance.targetRole,
      'target_country': instance.targetCountry,
      'current_status': instance.currentStatus,
    };
