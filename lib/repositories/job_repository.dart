import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:careeros_mobile/domain/models/lifecycle_event_model.dart';
import 'package:careeros_mobile/domain/models/job_entity.dart';

// Provides the injected SupabaseClient to the repository
final jobRepositoryProvider = Provider<JobRepository>((ref) {
  return JobRepository(Supabase.instance.client);
});

// A FutureProvider to easily consume the live V5 relational data in the UI
final v5JobsProvider = FutureProvider<List<Map<String, dynamic>>>((ref) async {
  final repository = ref.watch(jobRepositoryProvider);
  return repository.fetchV5Jobs();
});

class JobRepository {
  final SupabaseClient supabase;

  JobRepository(this.supabase);

  /// Executes a deeply joined relational query to fetch the job and 
  /// all its connected topology data in a single sweep via PostgREST.
  Future<List<Map<String, dynamic>>> fetchV5Jobs() async {
    try {
      final response = await supabase
          .from('v5_jobs')
          .select('''
            *,
            recruiting_body:v5_recruiting_bodies(*),
            taxonomies:v5_taxonomies(*),
            v5_eligibility_criteria (*),
            v5_vacancies (*),
            v5_syllabus_structures (*),
            v5_historical_cutoffs (*)
          ''');
          
      // Ensure strict type casting for the Flutter UI
      return List<Map<String, dynamic>>.from(response as List);
    } catch (e, stack) {
      print('🔥 SUPABASE FETCH ERROR: $e');
      print('🔥 STACKTRACE: $stack');
      throw Exception('Failed to execute V5 relational query: $e\n$stack');
    }
  }

  /// Fetches sector specific jobs securely using an inner join on the taxonomies relation
  Future<List<Map<String, dynamic>>> fetchSectorJobs(String taxonomyId) async {
    try {
      final response = await supabase
          .from('v5_jobs')
          .select('''
            *,
            recruiting_body:v5_recruiting_bodies(*),
            taxonomies:v5_taxonomies!inner(*),
            v5_eligibility_criteria (*),
            v5_vacancies (*),
            v5_syllabus_structures (*),
            v5_historical_cutoffs (*)
          ''')
          .eq('taxonomies.id', taxonomyId);
          
      return List<Map<String, dynamic>>.from(response as List);
    } catch (e, stack) {
      print('🔥 SUPABASE FETCH ERROR (SECTOR JOBS): $e');
      print('🔥 STACKTRACE: $stack');
      throw Exception('Failed to execute targeted Sector query: $e\n$stack');
    }
  }

  /// Fetches a chronological timeline of events for a specific job.
  Future<List<LifecycleEventModel>> getLifecycleForJob(String jobId) async {
    try {
      final response = await supabase
          .from('v5_lifecycle_events')
          .select()
          .eq('job_id', jobId)
          .order('start_date', ascending: true);
          
      final rawList = List<Map<String, dynamic>>.from(response as List);
      return rawList.map((json) => LifecycleEventModel.fromJson(json)).toList();
    } catch (e, stack) {
      print('🔥 SUPABASE LIFECYCLE FETCH ERROR: $e');
      print('🔥 STACKTRACE: $stack');
      throw Exception('Failed to fetch lifecycle events: $e\\n$stack');
    }
  }

  /// Fetches all jobs actively tracked by a specific user.
  Future<List<JobEntity>> getTrackedJobs(String userId) async {
    try {
      final response = await supabase
          .from('v5_user_tracking')
          .select('''
            tracking_status,
            notifications_enabled,
            v5_jobs!inner(
              *,
              recruiting_body:v5_recruiting_bodies(*),
              taxonomies:v5_taxonomies(*),
              v5_eligibility_criteria (*),
              v5_vacancies (*)
            )
          ''')
          .eq('user_id', userId)
          .eq('tracking_status', 'tracked');
          
      final rawList = List<Map<String, dynamic>>.from(response as List);
      
      return rawList.map((row) {
        final jobJson = row['v5_jobs'] as Map<String, dynamic>;
        return JobEntity.fromJson(jobJson);
      }).toList();
    } catch (e, stack) {
      print('🔥 SUPABASE TRACKING FETCH ERROR: $e');
      print('🔥 STACKTRACE: $stack');
      throw Exception('Failed to fetch tracked jobs: $e\\n$stack');
    }
  }


}
