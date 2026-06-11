import 'package:freezed_annotation/freezed_annotation.dart';

part 'fitness_score_model.freezed.dart';
part 'fitness_score_model.g.dart';

@freezed
class FitnessScore with _$FitnessScore {
  // Define a private constructor to allow custom getters inside the Freezed class
  const FitnessScore._();

  const factory FitnessScore({
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'base_fitness') @Default(10) int baseFitness,
    @JsonKey(name: 'momentum_multiplier') @Default(1.0) double momentumMultiplier,
    @JsonKey(name: 'last_calculated') DateTime? lastCalculated,
  }) = _FitnessScore;

  factory FitnessScore.fromJson(Map<String, dynamic> json) =>
      _$FitnessScoreFromJson(json);

  // Computed Business Logic
  int get totalScore => (baseFitness * momentumMultiplier).round();
}
