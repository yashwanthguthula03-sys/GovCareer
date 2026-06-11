import 'package:careeros_mobile/domain/models/job_entity.dart';

// ─────────────────────────────────────────────────────────────────────────────
// PersonalizedJobView
//
// Wraps GlobalState (JobEntity) with PersonalState (eligibility + tracking).
// This is what the UI renders — never mutate JobEntity directly.
// ─────────────────────────────────────────────────────────────────────────────
class PersonalizedJobView {
  final JobEntity job;

  // Personal State — computed per user
  final bool isEligible;         // true if user meets age + qualification criteria
  final int matchScore;          // 0–100: composite eligibility + interest score
  final bool isTracked;          // user has tracked this recruitment
  final String? applicationStatus;  // null | 'APPLIED' | 'EXAM_TAKEN' | etc.
  final int? daysUntilDeadline;     // null if no deadline
  final bool isRecommended;         // Career Graph Engine flagged this

  const PersonalizedJobView({
    required this.job,
    this.isEligible = false,
    this.matchScore = 0,
    this.isTracked = false,
    this.applicationStatus,
    this.daysUntilDeadline,
    this.isRecommended = false,
  });

  /// Returns user-facing urgency label.
  String? get urgencyLabel {
    if (daysUntilDeadline == null) return null;
    if (daysUntilDeadline! < 0) return 'Deadline Passed';
    if (daysUntilDeadline! == 0) return 'Last Day!';
    if (daysUntilDeadline! == 1) return 'Ends Tomorrow';
    if (daysUntilDeadline! <= 7) return 'Ends in $daysUntilDeadline days';
    return null;
  }

  /// Returns match score label string.
  String get matchLabel {
    if (matchScore >= 90) return 'Perfect Match';
    if (matchScore >= 75) return 'High Match';
    if (matchScore >= 50) return 'Good Match';
    if (matchScore >= 25) return 'Partial Match';
    return '';
  }
}
