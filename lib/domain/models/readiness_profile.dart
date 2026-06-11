import 'package:freezed_annotation/freezed_annotation.dart';

part 'readiness_profile.freezed.dart';
part 'readiness_profile.g.dart';

@freezed
class ReadinessProfile with _$ReadinessProfile {
  const ReadinessProfile._(); // Required to add getters/methods to Freezed classes.

  const factory ReadinessProfile({
    required int technicalScore,
    required int projectScore,
    required int problemSolvingScore,
    required int deploymentScore,
    required int communicationScore,
    required int industryScore,
  }) = _ReadinessProfile;

  factory ReadinessProfile.fromJson(Map<String, dynamic> json) => _$ReadinessProfileFromJson(json);

  // Compute total mathematically derived score
  int get totalScore {
    return ((technicalScore * 0.30) +
            (projectScore * 0.25) +
            (problemSolvingScore * 0.15) +
            (deploymentScore * 0.10) +
            (communicationScore * 0.10) +
            (industryScore * 0.10))
        .round()
        .clamp(0, 100);
  }
}
