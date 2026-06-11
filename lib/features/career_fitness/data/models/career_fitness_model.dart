import 'package:freezed_annotation/freezed_annotation.dart';

part 'career_fitness_model.freezed.dart';
part 'career_fitness_model.g.dart';

@freezed
class CareerFitnessModel with _$CareerFitnessModel {
  const factory CareerFitnessModel({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'total_score') @Default(0) int totalScore,
    @JsonKey(name: 'last_calculated_at') DateTime? lastCalculatedAt,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _CareerFitnessModel;

  factory CareerFitnessModel.fromJson(Map<String, dynamic> json) =>
      _$CareerFitnessModelFromJson(json);
}
