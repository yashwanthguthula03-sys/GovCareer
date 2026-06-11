class UserTrackingModel {
  final String id;
  final String userId;
  final String jobId;
  final String trackingStatus;
  final bool notificationsEnabled;

  UserTrackingModel({
    required this.id,
    required this.userId,
    required this.jobId,
    required this.trackingStatus,
    required this.notificationsEnabled,
  });

  factory UserTrackingModel.fromJson(Map<String, dynamic> json) {
    bool parseBool(dynamic val) {
      if (val is bool) return val;
      if (val is String) return val.toLowerCase() == 'true';
      if (val is int) return val == 1;
      return false;
    }

    return UserTrackingModel(
      id: json['id']?.toString() ?? '',
      userId: json['user_id']?.toString() ?? '',
      jobId: json['job_id']?.toString() ?? '',
      trackingStatus: json['tracking_status']?.toString() ?? 'untracked',
      notificationsEnabled: parseBool(json['notifications_enabled']),
    );
  }
}
