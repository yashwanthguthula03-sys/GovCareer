import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:careeros_mobile/features/retention/presentation/providers/dashboard_aggregator_provider.dart';
import 'package:careeros_mobile/features/fitness_engine/presentation/widgets/job_card.dart';

class DeadlinesScreen extends ConsumerWidget {
  const DeadlinesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboardStateAsync = ref.watch(dashboardAggregatorProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text("Upcoming Deadlines", style: TextStyle(color: Color(0xFF0F172A), fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Color(0xFF64748B)),
      ),
      body: dashboardStateAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text("Error: $err")),
        data: (state) {
          final trackedJobs = state.trackedJobs;

          if (trackedJobs.isEmpty) {
            return const Center(
              child: Text(
                "No upcoming deadlines found.",
                style: TextStyle(color: Color(0xFF64748B), fontSize: 16),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: trackedJobs.length,
            itemBuilder: (context, index) {
              final job = trackedJobs[index];
              return JobCard(job: job);
            },
          );
        },
      ),
    );
  }
}
