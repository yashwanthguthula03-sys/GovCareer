// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'evidence_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EvidenceModelImpl _$$EvidenceModelImplFromJson(Map<String, dynamic> json) =>
    _$EvidenceModelImpl(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      userMissionId: json['user_mission_id'] as String,
      proofUrl: json['proof_url'] as String?,
      verificationStatus: json['verification_status'] as String? ?? 'PENDING',
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$EvidenceModelImplToJson(_$EvidenceModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'user_mission_id': instance.userMissionId,
      'proof_url': instance.proofUrl,
      'verification_status': instance.verificationStatus,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
