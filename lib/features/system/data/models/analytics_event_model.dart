import 'package:freezed_annotation/freezed_annotation.dart';

part 'analytics_event_model.freezed.dart';
part 'analytics_event_model.g.dart';

@freezed
class AnalyticsEventModel with _$AnalyticsEventModel {
  const factory AnalyticsEventModel({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'event_name') required String eventName,
    Map<String, dynamic>? metadata,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  }) = _AnalyticsEventModel;

  factory AnalyticsEventModel.fromJson(Map<String, dynamic> json) =>
      _$AnalyticsEventModelFromJson(json);
}
