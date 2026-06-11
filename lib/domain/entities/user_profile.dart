class UserProfile {
  final String id;
  final String name;
  final String targetRole;
  final String currentStage;
  final String? academicTimeline;

  UserProfile({
    required this.id,
    required this.name,
    required this.targetRole,
    required this.currentStage,
    this.academicTimeline,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'targetRole': targetRole,
    'currentStage': currentStage,
    'academicTimeline': academicTimeline,
  };
}
