import 'package:isar/isar.dart';
import 'package:careeros_mobile/domain/taxonomy/taxonomy_models.dart';

part 'job_entity.g.dart';

@collection
class JobEntity {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  String id;

  String title;
  String? shortTitle;           // e.g., "SSC CGL 2027"
  RecruitingBodyModel? recruitingBody;
  List<TaxonomyModel> taxonomies;
  String recruitmentStatus;
  String competitionIndex;

  // ── Taxonomy (v6) ───────────────────────────────────────────
  String? sectorKey;            // 'railway' | 'banking' | 'ssc' | 'upsc' | etc.
  String? stateScope;           // 'All India' | 'Uttar Pradesh' | etc.

  // ── Timeline (v6) ───────────────────────────────────────────
  DateTime? applicationStartDate;
  DateTime? applicationLastDate;
  DateTime? admitCardDate;
  DateTime? examDate;
  DateTime? resultDate;

  // ── Vacancy Summary (v6) ────────────────────────────────────
  int? totalVacancies;          // denormalized for fast display
  int? vacancyUr;
  int? vacancyObc;
  int? vacancySc;
  int? vacancySt;
  int? vacancyEws;

  // ── Eligibility Summary (v6) ────────────────────────────────
  int? minAge;
  int? maxAge;
  String? qualificationKey;     // '10th' | '12th' | 'iti' | 'grad' | 'btech' | etc.
  String? requiredQualification;

  // ── Pay (v6) ────────────────────────────────────────────────
  String? payScale;

  // ── Source & Trust (v6) ─────────────────────────────────────
  String? notificationPdfUrl;
  String? applicationUrl;       // direct apply URL
  int? dataConfidenceScore;     // 0-100
  bool isVerified;

  DateTime updatedDate;

  List<JobEligibilityEntity> eligibility;
  List<JobVacancyEntity> vacancies;

  JobEntity({
    required this.id,
    required this.title,
    this.shortTitle,
    this.recruitingBody,
    this.taxonomies = const [],
    required this.recruitmentStatus,
    required this.competitionIndex,
    this.sectorKey,
    this.stateScope,
    this.applicationStartDate,
    this.applicationLastDate,
    this.admitCardDate,
    this.examDate,
    this.resultDate,
    this.totalVacancies,
    this.vacancyUr,
    this.vacancyObc,
    this.vacancySc,
    this.vacancySt,
    this.vacancyEws,
    this.minAge,
    this.maxAge,
    this.qualificationKey,
    this.requiredQualification,
    this.payScale,
    this.notificationPdfUrl,
    this.applicationUrl,
    this.dataConfidenceScore,
    this.isVerified = false,
    required this.updatedDate,
    required this.eligibility,
    required this.vacancies,
  });

  /// Days until application deadline. Null if no deadline set.
  @ignore
  int? get daysUntilDeadline {
    if (applicationLastDate == null) return null;
    return applicationLastDate!.difference(DateTime.now()).inDays;
  }

  /// True when deadline is within 7 days.
  @ignore
  bool get isUrgent => daysUntilDeadline != null && daysUntilDeadline! <= 7 && daysUntilDeadline! >= 0;

  factory JobEntity.fromJson(Map<String, dynamic> json) {
    DateTime? _parseDate(dynamic val) {
      if (val == null) return null;
      try { return DateTime.parse(val.toString()); } catch (_) { return null; }
    }
    int? _parseInt(dynamic val) => val == null ? null : int.tryParse(val.toString());

    try {
      return JobEntity(
        id: json['id']?.toString() ?? '',
        title: json['title']?.toString() ?? 'Unknown Title',
        shortTitle: json['short_title']?.toString(),
        recruitingBody: json['recruiting_body'] != null
            ? RecruitingBodyModel.fromJson(json['recruiting_body'])
            : (json['recruiting_body_abbr'] != null
                ? RecruitingBodyModel(name: json['recruiting_body']?.toString() ?? '')
                : null),
        taxonomies: (json['taxonomies'] as List?)
                ?.map((e) => TaxonomyModel.fromJson(e as Map<String, dynamic>))
                .toList() ??
            [],
        recruitmentStatus: json['recruitment_status']?.toString() ?? 'Unknown',
        competitionIndex: json['competition_index']?.toString() ?? 'Moderate',
        sectorKey: json['sector_key']?.toString(),
        stateScope: json['state_scope']?.toString(),
        applicationStartDate: _parseDate(json['application_start_date']),
        applicationLastDate: _parseDate(json['application_last_date']),
        admitCardDate: _parseDate(json['admit_card_date']),
        examDate: _parseDate(json['exam_date']),
        resultDate: _parseDate(json['result_date']),
        totalVacancies: _parseInt(json['total_vacancies']),
        vacancyUr: _parseInt(json['vacancy_ur']),
        vacancyObc: _parseInt(json['vacancy_obc']),
        vacancySc: _parseInt(json['vacancy_sc']),
        vacancySt: _parseInt(json['vacancy_st']),
        vacancyEws: _parseInt(json['vacancy_ews']),
        minAge: _parseInt(json['min_age']),
        maxAge: _parseInt(json['max_age']),
        qualificationKey: json['qualification_key']?.toString(),
        requiredQualification: json['required_qualification']?.toString(),
        payScale: json['pay_scale']?.toString(),
        notificationPdfUrl: json['notification_pdf_url']?.toString(),
        applicationUrl: json['official_portal_url']?.toString(),
        dataConfidenceScore: _parseInt(json['data_confidence_score']),
        isVerified: json['is_verified'] == true,
        updatedDate: _parseDate(json['updated_at']) ??
            _parseDate(json['updated_date']) ??
            _parseDate(json['created_at']) ??
            DateTime.now(),
        eligibility: (json['v5_eligibility_criteria'] as List?)
                ?.map((e) => JobEligibilityEntity.fromJson(e as Map<String, dynamic>))
                .toList() ??
            [],
        vacancies: (json['v5_vacancies'] as List?)
                ?.map((e) => JobVacancyEntity.fromJson(e as Map<String, dynamic>))
                .toList() ??
            [],
      );
    } catch (e, stack) {
      print('🔥 JSON PARSE ERROR ON DATA: $json');
      print('🔥 ERROR DETAILS: $e\n$stack');
      rethrow;
    }
  }
}

@embedded
class JobEligibilityEntity {
  String? requiredDegreeType;
  int? minimumAgeLimit;
  int? maximumAgeLimit;
  int? experienceYearsRequired;

  JobEligibilityEntity({
    this.requiredDegreeType,
    this.minimumAgeLimit,
    this.maximumAgeLimit,
    this.experienceYearsRequired,
  });

  factory JobEligibilityEntity.fromJson(Map<String, dynamic> json) {
    try {
      return JobEligibilityEntity(
        requiredDegreeType: json['required_degree_type']?.toString(),
        minimumAgeLimit: int.tryParse(json['minimum_age_limit']?.toString() ?? ''),
        maximumAgeLimit: int.tryParse(json['maximum_age_limit']?.toString() ?? ''),
        experienceYearsRequired: int.tryParse(json['experience_years_required']?.toString() ?? ''),
      );
    } catch (e, stack) {
      print('🔥 JSON PARSE ERROR IN ELIGIBILITY: $json');
      print('🔥 ERROR DETAILS: $e\n$stack');
      rethrow;
    }
  }
}

@embedded
class JobVacancyEntity {
  int? unreservedUr;
  int? totalAggregate;

  JobVacancyEntity({
    this.unreservedUr,
    this.totalAggregate,
  });

  factory JobVacancyEntity.fromJson(Map<String, dynamic> json) {
    try {
      return JobVacancyEntity(
        unreservedUr: int.tryParse(json['unreserved_ur']?.toString() ?? ''),
        totalAggregate: int.tryParse(json['total_aggregate']?.toString() ?? ''),
      );
    } catch (e, stack) {
      print('🔥 JSON PARSE ERROR IN VACANCY: $json');
      print('🔥 ERROR DETAILS: $e\n$stack');
      rethrow;
    }
  }
}
