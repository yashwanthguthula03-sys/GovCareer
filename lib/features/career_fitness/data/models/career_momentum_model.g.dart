// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'career_momentum_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CareerMomentumModelImpl _$$CareerMomentumModelImplFromJson(
        Map<String, dynamic> json) =>
    _$CareerMomentumModelImpl(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      weeklyDelta: (json['weekly_delta'] as num?)?.toInt() ?? 0,
      streakDays: (json['streak_days'] as num?)?.toInt() ?? 0,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$CareerMomentumModelImplToJson(
        _$CareerMomentumModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'weekly_delta': instance.weeklyDelta,
      'streak_days': instance.streakDays,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
