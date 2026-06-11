import 'package:flutter/foundation.dart';
import 'package:isar/isar.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:careeros_mobile/services/database_service.dart';
import 'package:careeros_mobile/domain/models/job_entity.dart';
import 'package:careeros_mobile/domain/models/user_profile_model.dart';
import 'package:careeros_mobile/domain/models/career_graph_model.dart';
import 'package:careeros_mobile/domain/taxonomy/taxonomy_models.dart';
import '../models/personalized_job_view.dart';

// ─────────────────────────────────────────────────────────────────────────────
// RecruitmentRepository
//
// Layer A (Global View): getAllJobs — no auth, serves from Isar + Supabase
// Layer B (Personal View): getPersonalizedFeed — auth required, overlays
//                          eligibility + Career Graph scores
//
// Read order: Isar cache → Supabase mv_recruitment_feed (materialized view)
// TTL: 15 minutes for feed cache
// ─────────────────────────────────────────────────────────────────────────────
class RecruitmentRepository {
  static const int _cacheTtlMinutes = 15;

  final SupabaseClient _supabase;
  final Isar _isar;

  RecruitmentRepository({SupabaseClient? supabase, Isar? isar})
      : _supabase = supabase ?? Supabase.instance.client,
        _isar = isar ?? DatabaseService.instance;

  // ═══════════════════════════════════════════════════════════════════════════
  // LAYER A — GLOBAL STATE
  // The complete Universal Government Career Database.
  // Every user sees the same data here. No auth required.
  // ═══════════════════════════════════════════════════════════════════════════

  /// Fetches all recruitments with optional filters.
  /// Returns Isar cache if fresh; fetches from Supabase otherwise.
  Future<List<JobEntity>> getAllJobs({
    String? sectorKey,
    String? stateScope,
    String? qualificationKey,
    String? searchQuery,
    String? status,
    int page = 0,
    int pageSize = 20,
  }) async {
    // Try Isar cache first
    final cached = await _getCachedJobs(
      sectorKey: sectorKey,
      stateScope: stateScope,
      qualificationKey: qualificationKey,
      searchQuery: searchQuery,
      page: page,
      pageSize: pageSize,
    );
    if (cached.isNotEmpty) return cached;

    // Fetch from Supabase materialized view
    return _fetchFromSupabase(
      sectorKey: sectorKey,
      stateScope: stateScope,
      qualificationKey: qualificationKey,
      searchQuery: searchQuery,
      status: status,
      page: page,
      pageSize: pageSize,
    );
  }

  /// Fetches from Isar cache (filtered).
  Future<List<JobEntity>> _getCachedJobs({
    String? sectorKey,
    String? stateScope,
    String? qualificationKey,
    String? searchQuery,
    int page = 0,
    int pageSize = 20,
  }) async {
    try {
      var query = _isar.jobEntitys.filter();

      // Check cache freshness — any job updated within TTL means cache is valid
      final cutoff = DateTime.now().subtract(Duration(minutes: _cacheTtlMinutes));
      final freshCount = await _isar.jobEntitys
          .filter()
          .updatedDateGreaterThan(cutoff)
          .count();

      // If no fresh entries exist, cache is stale
      if (freshCount == 0) return [];

      // Build filtered query
      var results = await _isar.jobEntitys
          .filter()
          .optional(sectorKey != null, (q) => q.sectorKeyEqualTo(sectorKey!))
          .optional(stateScope != null,
              (q) => q.stateScopeEqualTo(stateScope!).or().stateScopeEqualTo('All India'))
          .optional(qualificationKey != null,
              (q) => q.qualificationKeyEqualTo(qualificationKey!))
          .sortByUpdatedDateDesc()
          .offset(page * pageSize)
          .limit(pageSize)
          .findAll();

      // Client-side search filter (Isar doesn't support full-text)
      if (searchQuery != null && searchQuery.isNotEmpty) {
        final q = searchQuery.toLowerCase();
        results = results.where((j) =>
            j.title.toLowerCase().contains(q) ||
            (j.recruitingBody?.name?.toLowerCase().contains(q) == true) ||
            (j.stateScope?.toLowerCase().contains(q) == true)).toList();
      }

      return results;
    } catch (e) {
      debugPrint('⚠️ Isar cache read failed: $e');
      return [];
    }
  }

  /// Fetches from Supabase `mv_recruitment_feed` materialized view.
  Future<List<JobEntity>> _fetchFromSupabase({
    String? sectorKey,
    String? stateScope,
    String? qualificationKey,
    String? searchQuery,
    String? status,
    int page = 0,
    int pageSize = 20,
  }) async {
    try {
      var query = _supabase
          .from('mv_recruitment_feed')
          .select()
          .eq('is_active', true);

      if (sectorKey != null && sectorKey != 'all') {
        query = query.eq('sector_key', sectorKey);
      }
      if (qualificationKey != null) {
        query = query.eq('qualification_key', qualificationKey);
      }
      if (status != null) {
        query = query.eq('recruitment_status', status);
      }
      if (stateScope != null && stateScope != 'All India') {
        // Jobs scoped to this state OR All India
        query = query.or('state_scope.eq.$stateScope,state_scope.eq.All India');
      }
      if (searchQuery != null && searchQuery.isNotEmpty) {
        query = query.textSearch('search_vector', searchQuery, config: 'english');
      }

      final response = await query
          .order('is_urgent', ascending: false)
          .order('application_last_date', ascending: true)
          .order('published_at', ascending: false)
          .range(page * pageSize, (page + 1) * pageSize - 1);

      final rawList = response as List?;
      if (rawList == null) return [];

      final jobs = rawList.map((json) {
        try {
          return _jobFromMvJson(json as Map<String, dynamic>);
        } catch (e) {
          debugPrint('⚠️ Job parse error: $e');
          return null;
        }
      }).whereType<JobEntity>().toList();

      // Write to Isar cache (background)
      _cacheJobs(jobs);

      return jobs;
    } catch (e) {
      debugPrint('⚠️ Supabase fetch failed: $e');
      return [];
    }
  }

  /// Write jobs to Isar cache.
  Future<void> _cacheJobs(List<JobEntity> jobs) async {
    if (jobs.isEmpty) return;
    try {
      await _isar.writeTxn(() async {
        await _isar.jobEntitys.putAll(jobs);
      });
    } catch (e) {
      debugPrint('⚠️ Cache write failed: $e');
    }
  }

  /// Pre-fetch a sector's jobs and cache them for offline use.
  Future<void> prefetchAndCache(String? sectorKey) async {
    await getAllJobs(sectorKey: sectorKey, pageSize: 50);
  }

  /// Returns cached feed even if stale (used for offline mode).
  Future<List<JobEntity>> getCachedFeed({int limit = 30}) async {
    return await _isar.jobEntitys
        .where()
        .sortByUpdatedDateDesc()
        .limit(limit)
        .findAll();
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // LAYER B — PERSONAL STATE
  // Overlays eligibility + Career Graph intelligence onto global data.
  // Requires auth. The user's profile data never leaves the device.
  // ═══════════════════════════════════════════════════════════════════════════

  /// Returns personalized job feed with eligibility + match scores.
  Future<List<PersonalizedJobView>> getPersonalizedFeed({
    required UserProfileModel profile,
    required CareerGraphModel? graph,
    required Set<String> trackedJobIds,
    int limit = 20,
  }) async {
    // Determine which sectors to prioritize
    final prioritySectors = graph?.trackedSectors.take(3).toList() ?? [];

    // Fetch from global layer — prioritized by user's top sectors
    final allJobs = <JobEntity>[];
    for (final sector in prioritySectors) {
      final sectorJobs = await getAllJobs(
        sectorKey: sector,
        stateScope: profile.state,
        qualificationKey: profile.highestDegree,
        pageSize: 10,
      );
      allJobs.addAll(sectorJobs);
    }

    // De-duplicate
    final seen = <String>{};
    final unique = allJobs.where((j) => seen.add(j.id)).toList();

    // Overlay personal state
    final sectorScores = graph?.sectorInterestScores ?? {};

    return unique.take(limit).map((job) {
      final eligible = _computeEligibility(job, profile);
      final matchScore = _computeMatchScore(job, profile, sectorScores, eligible);
      final days = job.daysUntilDeadline;

      return PersonalizedJobView(
        job: job,
        isEligible: eligible,
        matchScore: matchScore,
        isTracked: trackedJobIds.contains(job.id),
        daysUntilDeadline: days,
        isRecommended: matchScore >= 70,
      );
    }).toList()
      ..sort((a, b) => b.matchScore.compareTo(a.matchScore));
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Eligibility Engine
  // Deterministic: given profile fields, compute eligibility boolean.
  // This runs 100% locally — no server call, no latency.
  // ─────────────────────────────────────────────────────────────────────────
  bool _computeEligibility(JobEntity job, UserProfileModel profile) {
    // Age check
    if (profile.birthYear != null) {
      final age = DateTime.now().year - profile.birthYear!;
      final minAge = job.minAge ?? 18;
      final maxAge = _getAgeRelaxedMax(job, profile);
      if (age < minAge || age > maxAge) return false;
    }

    // Qualification check
    if (job.qualificationKey != null && profile.highestDegree != null) {
      final required = job.qualificationKey!;
      final userQual = profile.highestDegree!;
      if (!_meetsQualification(userQual, required)) return false;
    }

    return true;
  }

  /// Returns age limit after category relaxation.
  int _getAgeRelaxedMax(JobEntity job, UserProfileModel profile) {
    final base = job.maxAge ?? 35;
    final cat = profile.category?.toUpperCase() ?? 'UR';
    switch (cat) {
      case 'OBC': return base + 3;
      case 'SC':
      case 'ST': return base + 5;
      case 'EWS': return base;
      default:    return base;
    }
  }

  /// Qualification hierarchy: higher qualifications qualify for lower-req jobs.
  bool _meetsQualification(String userQual, String required) {
    const hierarchy = ['10th', '12th', 'iti', 'grad', 'btech', 'mbbs', 'law', 'ca', 'pg', 'phd'];
    final userIdx = hierarchy.indexOf(userQual);
    final reqIdx = hierarchy.indexOf(required);
    if (userIdx == -1 || reqIdx == -1) return true; // Unknown → optimistic
    return userIdx >= reqIdx;
  }

  /// Composite match score 0–100.
  int _computeMatchScore(
    JobEntity job,
    UserProfileModel profile,
    Map<String, int> sectorScores,
    bool eligible,
  ) {
    if (!eligible) return 0;

    int score = 50; // Base score for all eligible jobs

    // Sector interest boost (up to +30)
    final sectorScore = sectorScores[job.sectorKey] ?? 0;
    score += (sectorScore * 0.3).round();

    // State match boost (+10)
    if (profile.state != null && job.stateScope == profile.state) {
      score += 10;
    }

    // Qualification exact match boost (+10)
    if (profile.highestDegree != null && job.qualificationKey == profile.highestDegree) {
      score += 10;
    }

    return score.clamp(0, 100);
  }

  // ─────────────────────────────────────────────────────────────────────────
  // JSON Parser — mv_recruitment_feed → JobEntity
  // ─────────────────────────────────────────────────────────────────────────
  JobEntity _jobFromMvJson(Map<String, dynamic> json) {
    DateTime? parseDate(dynamic val) {
      if (val == null) return null;
      try { return DateTime.parse(val.toString()); } catch (_) { return null; }
    }
    int? parseInt(dynamic val) => val == null ? null : int.tryParse(val.toString());

    return JobEntity(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? 'Unknown',
      shortTitle: json['short_title']?.toString(),
      recruitingBody: RecruitingBodyModel(
        name: json['recruiting_body']?.toString() ?? '',
      ),
      taxonomies: [],
      recruitmentStatus: json['recruitment_status']?.toString() ?? 'Unknown',
      competitionIndex: json['competition_index']?.toString() ?? 'Moderate',
      sectorKey: json['sector_key']?.toString(),
      stateScope: json['state_scope']?.toString(),
      applicationLastDate: parseDate(json['application_last_date']),
      examDate: parseDate(json['exam_date']),
      totalVacancies: parseInt(json['total_vacancies']),
      minAge: parseInt(json['min_age']),
      maxAge: parseInt(json['max_age']),
      qualificationKey: json['qualification_key']?.toString(),
      requiredQualification: json['required_qualification']?.toString(),
      payScale: json['pay_scale']?.toString(),
      notificationPdfUrl: json['notification_pdf_url']?.toString(),
      applicationUrl: json['official_portal_url']?.toString(),
      dataConfidenceScore: parseInt(json['data_confidence_score']),
      isVerified: json['is_verified'] == true,
      updatedDate: parseDate(json['updated_at']) ?? DateTime.now(),
      eligibility: [],
      vacancies: [],
    );
  }
}
