import 'package:freezed_annotation/freezed_annotation.dart';

part 'career_twin_model.freezed.dart';
part 'career_twin_model.g.dart';

@freezed
class CareerTwin with _$CareerTwin {
  const factory CareerTwin({
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'target_role') String? targetRole,
    @JsonKey(name: 'target_country') String? targetCountry,
    @JsonKey(name: 'current_status') String? currentStatus,
  }) = _CareerTwin;

  factory CareerTwin.fromJson(Map<String, dynamic> json) =>
      _$CareerTwinFromJson(json);
}