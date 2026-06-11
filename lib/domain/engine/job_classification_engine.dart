import 'package:careeros_mobile/domain/models/job_entity.dart';
import 'package:careeros_mobile/domain/models/user_profile_model.dart';
import 'package:careeros_mobile/domain/eligibility/eligibility_result.dart';
import 'package:careeros_mobile/domain/eligibility/eligibility_evaluator.dart';
import 'package:intl/intl.dart';

class JobClassificationResult {
  final MatchStatus eligibilityStatus;
  final String verificationStatus;
  final String formattedVacancies;
  final String? rejectionReason;

  const JobClassificationResult({
    required this.eligibilityStatus,
    required this.verificationStatus,
    required this.formattedVacancies,
    this.rejectionReason,
  });
}

class JobClassificationEngine {
  static JobClassificationResult classify(JobEntity job, UserProfileModel? profile) {
    // 1. Eligibility
    MatchStatus eligibilityStatus;
    String? rejectionReason;

    if (profile == null) {
      eligibilityStatus = MatchStatus.classificationPending;
    } else {
      final eligibilityResult = EligibilityEvaluator.evaluate(profile, job);
      eligibilityStatus = eligibilityResult.status;
      rejectionReason = eligibilityResult.rejectionReason;
    }

    // 2. Verification
    // A job is verified if its recruiting body has a trust score > 0 (or simply exists as trusted)
    String verificationStatus = 'unverified';
    final trustScore = job.recruitingBody?.trustScore;
    if (trustScore != null && trustScore > 0) {
      verificationStatus = 'verified';
    } else if (job.recruitingBody?.officialSite != null && job.recruitingBody!.officialSite!.isNotEmpty) {
      verificationStatus = 'verified';
    }

    // 3. Vacancies
    final int? rawVacancies = job.vacancies.isNotEmpty ? job.vacancies.first.totalAggregate : null;
    String formattedVacancies = "Vacancies Under Verification";
    if (rawVacancies != null && rawVacancies > 0) {
      formattedVacancies = "${NumberFormat.decimalPattern().format(rawVacancies)} Verified Vacancies";
    }

    return JobClassificationResult(
      eligibilityStatus: eligibilityStatus,
      verificationStatus: verificationStatus,
      formattedVacancies: formattedVacancies,
      rejectionReason: rejectionReason,
    );
  }
}
