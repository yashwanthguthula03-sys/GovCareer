import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:careeros_mobile/domain/models/user_profile_model.dart';
import 'package:careeros_mobile/domain/models/job_entity.dart';
import 'package:careeros_mobile/domain/eligibility/eligibility_result.dart';
import 'package:careeros_mobile/domain/eligibility/eligibility_evaluator.dart';
import 'package:careeros_mobile/providers/job_provider.dart';
import 'package:careeros_mobile/features/retention/presentation/providers/user_profile_provider.dart';

final matchedJobsProvider = Provider<List<JobEntity>>((ref) {
  final jobsAsync = ref.watch(v5JobsProvider);
  final profileAsync = ref.watch(userProfileProvider);

  if (jobsAsync.value == null || profileAsync.value == null) {
    return [];
  }

  final jobs = jobsAsync.value!;
  final profile = profileAsync.value!;
  
  final List<JobEntity> validJobs = [];

  for (final job in jobs) {
    final result = EligibilityEvaluator.evaluate(profile, job);
    if (!result.isNotEligible) {
      // Temporarily store MatchStatus on the JobEntity or just use sort logic
      // Since we need to sort them, we can wrap them in a local tuple or just rely on a re-eval for sorting if fast enough
      validJobs.add(job);
    }
  }

  // Sort: highMatch -> eligible -> conditional -> explore
  validJobs.sort((a, b) {
    final resA = EligibilityEvaluator.evaluate(profile, a);
    final resB = EligibilityEvaluator.evaluate(profile, b);
    
    // Custom sort order based on enum index, since explore is now added
    int getOrder(MatchStatus status) {
      switch (status) {
        case MatchStatus.eligible: return 0;
        case MatchStatus.reviewRequired: return 1;
        case MatchStatus.classificationPending: return 2;
        case MatchStatus.notEligible: return 3;
      }
    }
    
    return getOrder(resA.status).compareTo(getOrder(resB.status));
  });

  return validJobs;
});
