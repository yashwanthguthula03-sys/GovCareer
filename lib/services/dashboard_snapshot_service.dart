import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:careeros_mobile/domain/models/dashboard_snapshot.dart';
import 'package:careeros_mobile/features/fitness_engine/presentation/providers/matched_jobs_provider.dart';
import 'package:careeros_mobile/features/retention/presentation/providers/dashboard_aggregator_provider.dart';

final dashboardSnapshotProvider = FutureProvider.autoDispose<DashboardSnapshot>((ref) async {
  final matchedJobs = ref.watch(matchedJobsProvider);
  final eligibleJobsCount = matchedJobs.length;

  // 2. Get Tracked Recruitments and Deadlines
  final dashboardState = await ref.watch(dashboardAggregatorProvider.future);
  final trackedRecruitmentsCount = dashboardState.activeTrackedCount;
  final upcomingDeadlinesCount = dashboardState.upcomingDeadlinesCount;
  
  // 3. Upcoming Events Count (Simplified for now, can map from timeline events later)
  final upcomingEventsCount = upcomingDeadlinesCount; 

  // 4. Dynamic Hero Card Logic
  String priorityTitle = "Explore";
  String prioritySubtitle = "Find your next career move.";
  String priorityActionRoute = "/home";

  if (upcomingDeadlinesCount > 0) {
    priorityTitle = "Priority Today";
    prioritySubtitle = "$upcomingDeadlinesCount deadlines approaching.";
    priorityActionRoute = "/deadlines";
  } else if (eligibleJobsCount > 0) {
    priorityTitle = "New Matches";
    prioritySubtitle = "You have $eligibleJobsCount eligible opportunities.";
    priorityActionRoute = "/matched_jobs";
  }

  return DashboardSnapshot(
    eligibleJobsCount: eligibleJobsCount,
    trackedRecruitmentsCount: trackedRecruitmentsCount,
    upcomingDeadlinesCount: upcomingDeadlinesCount,
    upcomingEventsCount: upcomingEventsCount,
    priorityTitle: priorityTitle,
    prioritySubtitle: prioritySubtitle,
    priorityActionRoute: priorityActionRoute,
  );
});
