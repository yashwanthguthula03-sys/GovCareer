import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:careeros_mobile/domain/models/job_entity.dart';
import 'package:careeros_mobile/providers/job_provider.dart';
import 'package:careeros_mobile/features/fitness_engine/presentation/widgets/job_card.dart';

abstract final class _C {
  static const Color bg         = Color(0xFF111111);
  static const Color textHi     = Color(0xFFFFFFFF);
  static const Color textMid    = Color(0xFFA0A0A0);
}

class SectorJobsScreen extends ConsumerWidget {
  final String? taxonomyId;
  final String sectorName;

  const SectorJobsScreen({super.key, this.taxonomyId, required this.sectorName});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (taxonomyId == null) {
      return Scaffold(
        backgroundColor: _C.bg,
        appBar: AppBar(
          backgroundColor: _C.bg,
          elevation: 0,
          title: Text(
            "$sectorName Sector",
            style: const TextStyle(color: _C.textHi, fontWeight: FontWeight.bold),
          ),
          iconTheme: const IconThemeData(color: _C.textHi),
        ),
        body: const Center(child: Text("Invalid sector ID", style: TextStyle(color: Colors.red))),
      );
    }
    
    final jobsAsync = ref.watch(sectorJobsProvider(taxonomyId!));

    return Scaffold(
      backgroundColor: _C.bg,
      appBar: AppBar(
        backgroundColor: _C.bg,
        elevation: 0,
        title: Text(
          "$sectorName Sector",
          style: const TextStyle(color: _C.textHi, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: _C.textHi),
      ),
      body: jobsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator(color: _C.textHi)),
        error: (err, stack) => Center(child: Text("Error: $err", style: const TextStyle(color: Colors.red))),
        data: (sectorJobs) {

          if (sectorJobs.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.business_center_outlined, size: 64, color: _C.textMid),
                  const SizedBox(height: 16),
                  const Text(
                    "No active jobs found",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: _C.textHi),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "There are currently no active roles in $sectorName.",
                    style: const TextStyle(color: _C.textMid),
                  ),
                ],
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: sectorJobs.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              return JobCard(job: sectorJobs[index]);
            },
          );
        },
      ),
    );
  }
}
