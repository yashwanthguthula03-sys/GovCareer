// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fitness_score_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FitnessScoreImpl _$$FitnessScoreImplFromJson(Map<String, dynamic> json) =>
    _$FitnessScoreImpl(
      userId: json['user_id'] as String,
      baseFitness: (json['base_fitness'] as num?)?.toInt() ?? 10,
      momentumMultiplier:
          (json['momentum_multiplier'] as num?)?.toDouble() ?? 1.0,
      lastCalculated: json['last_calculated'] == null
          ? null
          : DateTime.parse(json['last_calculated'] as String),
    );

Map<String, dynamic> _$$FitnessScoreImplToJson(_$FitnessScoreImpl instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'base_fitness': instance.baseFitness,
      'momentum_multiplier': instance.momentumMultiplier,
      'last_calculated': instance.lastCalculated?.toIso8601String(),
    };
