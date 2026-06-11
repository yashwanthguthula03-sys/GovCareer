import 'package:freezed_annotation/freezed_annotation.dart';

part 'ai_memory_model.freezed.dart';
part 'ai_memory_model.g.dart';

@freezed
class AiMemoryModel with _$AiMemoryModel {
  const factory AiMemoryModel({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    required String key,
    Map<String, dynamic>? value,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _AiMemoryModel;

  factory AiMemoryModel.fromJson(Map<String, dynamic> json) =>
      _$AiMemoryModelFromJson(json);
}
