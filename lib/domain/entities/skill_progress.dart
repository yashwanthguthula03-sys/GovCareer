class SkillProgress {
  final String skillName;
  final int completionPercentage;
  final String validationSource;
  final String confidenceLevel;

  SkillProgress({
    required this.skillName,
    required this.completionPercentage,
    required this.validationSource,
    required this.confidenceLevel,
  });

  Map<String, dynamic> toJson() => {
    'skillName': skillName,
    'completionPercentage': completionPercentage,
    'validationSource': validationSource,
    'confidenceLevel': confidenceLevel,
  };
}
