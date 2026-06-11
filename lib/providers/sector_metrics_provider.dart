import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:careeros_mobile/domain/models/sector_metric.dart';
import 'package:careeros_mobile/providers/job_provider.dart';

final sectorMetricsProvider = Provider<List<SectorMetric>>((ref) {
  final jobsAsync = ref.watch(v5JobsProvider);

  if (jobsAsync.value == null) {
    return [];
  }

  final jobs = jobsAsync.value!;
  
  // Aggregate jobs by taxonomyId (or fallback to sectorName if null)
  final Map<String, SectorMetric> sectorMap = {};

  for (final job in jobs) {
    final taxonomy = job.taxonomies.isNotEmpty ? job.taxonomies.first : null;
    if (taxonomy == null || taxonomy.name == null || taxonomy.id == null) {
      continue; // Purge invalid/unmapped taxonomies
    }
    
    final sectorName = taxonomy.name!;
    final taxonomyId = taxonomy.id!;
    final mapKey = taxonomyId;
    
    // Sum vacancies if available
    int vacancies = 0;
    if (job.vacancies.isNotEmpty) {
      for (final v in job.vacancies) {
        vacancies += v.totalAggregate ?? 0;
      }
    }

    if (sectorMap.containsKey(mapKey)) {
      final current = sectorMap[mapKey]!;
      sectorMap[mapKey] = SectorMetric(
        taxonomyId: taxonomyId,
        sectorName: sectorName,
        activeJobsCount: current.activeJobsCount + 1,
        totalEstimatedVacancies: current.totalEstimatedVacancies + vacancies,
      );
    } else {
      sectorMap[mapKey] = SectorMetric(
        taxonomyId: taxonomyId,
        sectorName: sectorName,
        activeJobsCount: 1,
        totalEstimatedVacancies: vacancies,
      );
    }
  }

  final sortedSectors = sectorMap.values.toList();
  // Sort by highest number of active jobs
  sortedSectors.sort((a, b) => b.activeJobsCount.compareTo(a.activeJobsCount));
  return sortedSectors;
});
