import 'package:freezed_annotation/freezed_annotation.dart';

part 'certificate_model.freezed.dart';
part 'certificate_model.g.dart';

@freezed
class CertificateModel with _$CertificateModel {
  const factory CertificateModel({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    required String name,
    String? issuer,
    @JsonKey(name: 'date_acquired') DateTime? dateAcquired,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _CertificateModel;

  factory CertificateModel.fromJson(Map<String, dynamic> json) =>
      _$CertificateModelFromJson(json);
}
