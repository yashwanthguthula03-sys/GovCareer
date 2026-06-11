import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:careeros_mobile/domain/models/job_entity.dart';
import 'package:careeros_mobile/providers/user_tracking_provider.dart';
import 'package:careeros_mobile/repositories/job_repository.dart';
import 'package:careeros_mobile/providers/timeline_engine_provider.dart';
import 'package:careeros_mobile/domain/models/lifecycle_event_model.dart';

class DashboardState {
  final int activeTrackedCount;
  final int upcomingDeadlinesCount;
  final List<JobEntity> trackedJobs;

  DashboardState({
    required this.activeTrackedCount,
    required this.upcomingDeadlinesCount,
    required this.trackedJobs,
  });
}

class _JobDatePair {
  final JobEntity job;
  final DateTime? date;
  _JobDatePair(this.job, this.date);
}

final dashboardAggregatorProvider = FutureProvider.autoDispose<DashboardState>((ref) async {
  // 1. Watch the instant optimistic tracking state
  final trackingState = ref.watch(userTrackingProvider);
  final trackedMap = trackingState.valueOrNull ?? {};
  
  // 2. Filter to only actively followed jobs
  final activeTrackedJobIds = trackedMap.entries
      .where((e) => e.value.trackingStatus != 'untracked')
      .map((e) => e.key)
      .toList();

  if (activeTrackedJobIds.isEmpty) {
    return DashboardState(
      activeTrackedCount: 0,
      upcomingDeadlinesCount: 0,
      trackedJobs: [],
    );
  }

  // 3. Fetch jobs from backend repository
  final jobRepository = ref.watch(jobRepositoryProvider);
  final userId = trackedMap.values.first.userId;
  final allTrackedJobs = await jobRepository.getTrackedJobs(userId);
  
  // 4. Ensure we only display what is strictly active in the local state
  final validTrackedJobs = allTrackedJobs.where((j) => activeTrackedJobIds.contains(j.id)).toList();

  int upcomingDeadlinesCount = 0;

  // 5. Concurrently resolve timelines to compute deadlines and urgency
  final timelines = await Future.wait(
    validTrackedJobs.map((job) => ref.watch(timelineEngineProvider(job.id).future))
  );

  final jobDatePairs = <_JobDatePair>[];

  for (int i = 0; i < validTrackedJobs.length; i++) {
    final job = validTrackedJobs[i];
    final nodes = timelines[i];
    
    DateTime? nearestDate;
    
    for (final node in nodes) {
      if ((node.state == EventState.active || node.state == EventState.upcoming) && node.event.endDate != null) {
        final daysLeft = node.event.endDate!.difference(DateTime.now()).inDays;
        
        // Count if deadline is strictly less than 7 days away and hasn't already passed
        if (daysLeft >= 0 && daysLeft < 7) {
          upcomingDeadlinesCount++;
        }
        
        if (nearestDate == null || node.event.endDate!.isBefore(nearestDate)) {
          nearestDate = node.event.endDate;
        }
      }
    }
    jobDatePairs.add(_JobDatePair(job, nearestDate));
  }

  // 6. Sort tracked jobs by the nearest upcoming event date
  jobDatePairs.sort((a, b) {
    if (a.date == null && b.date == null) return 0;
    if (a.date == null) return 1;
    if (b.date == null) return -1;
    return a.date!.compareTo(b.date!);
  });

  return DashboardState(
    activeTrackedCount: validTrackedJobs.length,
    upcomingDeadlinesCount: upcomingDeadlinesCount,
    trackedJobs: jobDatePairs.map((e) => e.job).toList(),
  );
});
