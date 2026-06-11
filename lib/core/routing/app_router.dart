import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:careeros_mobile/features/auth/presentation/screens/auth_checker.dart';
import 'package:careeros_mobile/core/widgets/main_scaffold.dart';
import 'package:careeros_mobile/features/fitness_engine/presentation/screens/job_detail_screen.dart';
import 'package:careeros_mobile/features/retention/presentation/screens/tracking/deadlines_screen.dart';
import 'package:careeros_mobile/features/fitness_engine/presentation/screens/matched_jobs_screen.dart';
import 'package:careeros_mobile/features/fitness_engine/presentation/screens/sector_jobs_screen.dart';
import 'package:careeros_mobile/features/profile/presentation/screens/data_vault_screen.dart';

import 'package:careeros_mobile/domain/models/job_entity.dart';
import 'package:careeros_mobile/domain/taxonomy/taxonomy_models.dart';


class AppRouter {
  static final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

  static final GoRouter router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/',
    restorationScopeId: 'router',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const AuthChecker(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const MainScaffold(),
      ),
      GoRoute(
        path: '/deadlines',
        builder: (context, state) => const DeadlinesScreen(),
      ),
      GoRoute(
        path: '/matched_jobs',
        builder: (context, state) => const MatchedJobsScreen(),
      ),
      GoRoute(
        path: '/data_vault',
        builder: (context, state) => const DataVaultScreen(),
      ),
      GoRoute(
        path: '/sector_jobs',
        builder: (context, state) {
          final extraMap = state.extra as Map<String, dynamic>? ?? {};
          final taxonomyId = extraMap['taxonomyId'] as String?;
          final sectorName = extraMap['sectorName'] as String? ?? 'Sector Jobs';
          return SectorJobsScreen(taxonomyId: taxonomyId, sectorName: sectorName);
        },
      ),
      GoRoute(
        path: '/job_detail',
        builder: (context, state) {
          final extraJob = state.extra as JobEntity?;
          if (extraJob != null) {
            return JobDetailScreen(job: extraJob);
          }

          // Deep Link Fallback (e.g., from FCM Push Notification)
          final jobId = state.uri.queryParameters['id'] ?? "unknown-id";
          final fallbackJob = JobEntity(
            id: jobId,
            title: "Urgent Deadline Detected",
            recruitingBody: RecruitingBodyModel(name: "Deep Link Fetched Target"),
            recruitmentStatus: "Open",
            competitionIndex: "High",
            updatedDate: DateTime.now(),
            eligibility: [],
            vacancies: [],
          );
          return JobDetailScreen(job: fallbackJob);
        },
      ),
    ],
  );
}
