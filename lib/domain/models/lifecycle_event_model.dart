class LifecycleEventModel {
  final String id;
  final String jobId;
  final String stageName;
  final String stageStatus;
  final DateTime? startDate;
  final DateTime? endDate;
  final String? officialUrl;

  LifecycleEventModel({
    required this.id,
    required this.jobId,
    required this.stageName,
    required this.stageStatus,
    this.startDate,
    this.endDate,
    this.officialUrl,
  });

  factory LifecycleEventModel.fromJson(Map<String, dynamic> json) {
    DateTime? parseDate(dynamic val) {
      if (val == null) return null;
      if (val is String) {
        return DateTime.tryParse(val);
      }
      return null;
    }

    return LifecycleEventModel(
      id: json['id']?.toString() ?? '',
      jobId: json['job_id']?.toString() ?? '',
      stageName: json['stage_name']?.toString() ?? 'Unknown Stage',
      stageStatus: json['stage_status']?.toString() ?? 'Pending',
      startDate: parseDate(json['start_date']),
      endDate: parseDate(json['end_date']),
      officialUrl: json['official_url']?.toString(),
    );
  }
}

enum EventState { completed, active, upcoming, unknown }

class TimelineNode {
  final LifecycleEventModel event;
  final EventState state;
  final bool isCurrent;

  TimelineNode({
    required this.event,
    required this.state,
    required this.isCurrent,
  });
}
