import 'package:freezed_annotation/freezed_annotation.dart';

part 'evidence_model.freezed.dart';
part 'evidence_model.g.dart';

@freezed
class EvidenceModel with _$EvidenceModel {
  const factory EvidenceModel({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'user_mission_id') required String userMissionId,
    @JsonKey(name: 'proof_url') String? proofUrl,
    @JsonKey(name: 'verification_status') @Default('PENDING') String verificationStatus,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _EvidenceModel;

  factory EvidenceModel.fromJson(Map<String, dynamic> json) =>
      _$EvidenceModelFromJson(json);
}
