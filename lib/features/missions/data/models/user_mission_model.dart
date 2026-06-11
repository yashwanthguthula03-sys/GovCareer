import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_mission_model.freezed.dart';
part 'user_mission_model.g.dart';

@freezed
class UserMissionModel with _$UserMissionModel {
  const factory UserMissionModel({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'mission_id') required String missionId,
    @Default('PENDING') String status,
    @JsonKey(name: 'completed_at') DateTime? completedAt,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _UserMissionModel;

  factory UserMissionModel.fromJson(Map<String, dynamic> json) =>
      _$UserMissionModelFromJson(json);
}
