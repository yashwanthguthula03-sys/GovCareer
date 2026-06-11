import 'package:freezed_annotation/freezed_annotation.dart';

part 'career_target.freezed.dart';
part 'career_target.g.dart';

@freezed
class CareerTarget with _$CareerTarget {
  const factory CareerTarget({
    required String id,
    required String title,
    required int globalDemandScore,
    required List<String> requiredSkills,
  }) = _CareerTarget;

  factory CareerTarget.fromJson(Map<String, dynamic> json) => _$CareerTargetFromJson(json);
}
