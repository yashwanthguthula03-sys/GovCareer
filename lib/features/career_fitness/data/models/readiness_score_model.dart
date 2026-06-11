import 'package:freezed_annotation/freezed_annotation.dart';

part 'readiness_score_model.freezed.dart';
part 'readiness_score_model.g.dart';

@freezed
class ReadinessScoreModel with _$ReadinessScoreModel {
  const factory ReadinessScoreModel({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'track_type') required String trackType,
    @Default(0) int score,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _ReadinessScoreModel;

  factory ReadinessScoreModel.fromJson(Map<String, dynamic> json) =>
      _$ReadinessScoreModelFromJson(json);
}
