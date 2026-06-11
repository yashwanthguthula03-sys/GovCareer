class MissionEntity {
  final String id;
  final String title;
  final String bottleneckId;
  final double expectedReadinessGain;
  final int estimatedMinutes;
  final String whyItMatters;

  MissionEntity({
    required this.id,
    required this.title,
    required this.bottleneckId,
    required this.expectedReadinessGain,
    required this.estimatedMinutes,
    required this.whyItMatters,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'bottleneckId': bottleneckId,
    'expectedReadinessGain': expectedReadinessGain,
    'estimatedMinutes': estimatedMinutes,
    'whyItMatters': whyItMatters,
  };
}
