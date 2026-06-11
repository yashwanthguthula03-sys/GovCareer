enum MatchStatus {
  eligible,
  notEligible,
  reviewRequired,
  classificationPending,
}

class EligibilityResult {
  final MatchStatus status;
  final String? rejectionReason;
  final List<String> passedCriteria;
  final List<String> failedCriteria;

  const EligibilityResult({
    required this.status,
    this.rejectionReason,
    required this.passedCriteria,
    required this.failedCriteria,
  });

  bool get isEligible => status == MatchStatus.eligible;
  bool get isNotEligible => status == MatchStatus.notEligible;
  bool get isReviewRequired => status == MatchStatus.reviewRequired;
  bool get isClassificationPending => status == MatchStatus.classificationPending;
}
