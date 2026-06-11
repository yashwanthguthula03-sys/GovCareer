import 'package:freezed_annotation/freezed_annotation.dart';

part 'ai_conversation_model.freezed.dart';
part 'ai_conversation_model.g.dart';

@freezed
class AiConversationModel with _$AiConversationModel {
  const factory AiConversationModel({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    required String role,
    required String message,
    @JsonKey(name: 'tokens_used') @Default(0) int tokensUsed,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _AiConversationModel;

  factory AiConversationModel.fromJson(Map<String, dynamic> json) =>
      _$AiConversationModelFromJson(json);
}
