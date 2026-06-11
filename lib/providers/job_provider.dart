import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:careeros_mobile/repositories/job_repository.dart';
import 'package:careeros_mobile/domain/models/job_entity.dart';

final v5JobsProvider = FutureProvider<List<JobEntity>>((ref) async {
  final repository = ref.watch(jobRepositoryProvider);
  final data = await repository.fetchV5Jobs();
  final rawList = data.map((json) => JobEntity.fromJson(json)).toList();
  
  // Absolute uniqueness filter based on job.id
  final uniqueMap = <String, JobEntity>{};
  for (var job in rawList) {
    uniqueMap[job.id] = job; // Overwrites duplicates, ensuring 1 instance per ID
  }
  final uniqueJobs = uniqueMap.values.toList();
  uniqueJobs.sort((a, b) => b.updatedDate.compareTo(a.updatedDate));
  
  return uniqueJobs;
});

final sectorJobsProvider = FutureProvider.family<List<JobEntity>, String>((ref, taxonomyId) async {
  final repository = ref.watch(jobRepositoryProvider);
  final data = await repository.fetchSectorJobs(taxonomyId);
  final rawList = data.map((json) => JobEntity.fromJson(json)).toList();
  
  // Absolute uniqueness filter based on job.id
  final uniqueMap = <String, JobEntity>{};
  for (var job in rawList) {
    uniqueMap[job.id] = job;
  }
  final uniqueJobs = uniqueMap.values.toList();
  uniqueJobs.sort((a, b) => b.updatedDate.compareTo(a.updatedDate));
  
  return uniqueJobs;
});
