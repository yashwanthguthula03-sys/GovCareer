import 'package:freezed_annotation/freezed_annotation.dart';

part 'project_evidence.freezed.dart';
part 'project_evidence.g.dart';

@freezed
class ProjectEvidence with _$ProjectEvidence {
  const factory ProjectEvidence({
    required String id,
    required String projectName,
    required List<String> skillsUtilized,
    required int impactScore,
  }) = _ProjectEvidence;

  factory ProjectEvidence.fromJson(Map<String, dynamic> json) => _$ProjectEvidenceFromJson(json);
}
