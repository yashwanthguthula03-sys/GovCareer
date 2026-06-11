class DashboardSnapshot {
  final int eligibleJobsCount;
  final int trackedRecruitmentsCount;
  final int upcomingDeadlinesCount;
  final int upcomingEventsCount;
  
  final String priorityTitle;
  final String prioritySubtitle;
  final String priorityActionRoute;

  DashboardSnapshot({
    required this.eligibleJobsCount,
    required this.trackedRecruitmentsCount,
    required this.upcomingDeadlinesCount,
    required this.upcomingEventsCount,
    required this.priorityTitle,
    required this.prioritySubtitle,
    required this.priorityActionRoute,
  });
}
