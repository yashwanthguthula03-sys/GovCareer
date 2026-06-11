import 'package:freezed_annotation/freezed_annotation.dart';

part 'career_momentum_model.freezed.dart';
part 'career_momentum_model.g.dart';

@freezed
class CareerMomentumModel with _$CareerMomentumModel {
  const factory CareerMomentumModel({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'weekly_delta') @Default(0) int weeklyDelta,
    @JsonKey(name: 'streak_days') @Default(0) int streakDays,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _CareerMomentumModel;

  factory CareerMomentumModel.fromJson(Map<String, dynamic> json) =>
      _$CareerMomentumModelFromJson(json);
}
