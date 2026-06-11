import 'package:careeros_mobile/domain/models/user_profile_model.dart';
import 'package:careeros_mobile/domain/models/job_entity.dart';
import 'package:careeros_mobile/domain/eligibility/education_taxonomy.dart';
import 'package:careeros_mobile/domain/eligibility/eligibility_result.dart';

class EligibilityEvaluator {
  static EligibilityResult evaluate(UserProfileModel profile, JobEntity job) {
    List<String> passedCriteria = [];
    List<String> failedCriteria = [];
    bool isReviewRequired = false;

    // STEP 1: Age & Relaxation Math
    final eligibility = job.eligibility.isNotEmpty ? job.eligibility.first : null;
    if (eligibility == null || eligibility.maximumAgeLimit == null || eligibility.minimumAgeLimit == null) {
      isReviewRequired = true;
      passedCriteria.add("Age limits not clearly specified in job.");
    } else if (profile.dateOfBirth == null) {
      failedCriteria.add("Date of birth missing from profile.");
    } else {
      final reckoningDate = job.updatedDate;
      final dob = DateTime.tryParse(profile.dateOfBirth!) ?? DateTime.now();
      int ageInYears = reckoningDate.year - dob.year;
      if (reckoningDate.month < dob.month ||
          (reckoningDate.month == dob.month && reckoningDate.day < dob.day)) {
        ageInYears--;
      }

      int relaxation = 0;
      final category = profile.category?.toLowerCase() ?? '';
      if (category.contains('sc') || category.contains('st')) {
        relaxation = 5;
      } else if (category.contains('obc')) {
        relaxation = 3;
      } else if (category.contains('pwbd') || category.contains('pwd')) {
        relaxation = 10;
      }

      final effectiveMaxAge = eligibility.maximumAgeLimit! + relaxation;

      if (ageInYears < eligibility.minimumAgeLimit!) {
        failedCriteria.add("Age ($ageInYears) is below minimum required (${eligibility.minimumAgeLimit}).");
      } else if (ageInYears > effectiveMaxAge) {
        failedCriteria.add("Age ($ageInYears) exceeds maximum limit ($effectiveMaxAge incl. category relaxation).");
      } else {
        passedCriteria.add("Age ($ageInYears) is within allowed limits ($effectiveMaxAge).");
      }
    }

    // STEP 2: Education Level Math
    final userEduLevel = EducationTaxonomy.parseEducationLevel(profile.highestDegree);
    
    // Fallback if the job entity hasn't migrated to use a direct education string yet.
    // Assuming JobEntity has `eligibility` list, we extract education requirement if available
    String? requiredDegreeRaw;
    String? requiredStreamRaw;
    if (eligibility != null) {
      requiredDegreeRaw = eligibility.requiredDegreeType;
      // Stream/specialization is not yet available on JobEligibilityEntity
      requiredStreamRaw = null; 
    }

    final jobEduLevel = EducationTaxonomy.parseEducationLevel(requiredDegreeRaw);

    if (jobEduLevel != EducationLevel.none) {
      if (userEduLevel.weight < jobEduLevel.weight) {
        failedCriteria.add("Education level (${userEduLevel.name}) does not meet requirement (${jobEduLevel.name}).");
      } else {
        passedCriteria.add("Education level meets requirement.");
      }
    } else {
      isReviewRequired = true;
      passedCriteria.add("Specific education degree not required.");
    }

    // STEP 3: Stream/Branch Strict Matching
    if (requiredStreamRaw != null && 
        requiredStreamRaw.trim().isNotEmpty && 
        requiredStreamRaw.toLowerCase() != 'any') {
      
      final requiredStream = _normalizeString(requiredStreamRaw);
      final userStream = _normalizeString(profile.branch);

      if (userStream.isEmpty) {
        isReviewRequired = true;
        failedCriteria.add("Profile lacks branch/specialization, but job strictly requires: $requiredStreamRaw.");
      } else {
        // Fuzzy intersection
        if (requiredStream.contains(userStream) || userStream.contains(requiredStream)) {
          passedCriteria.add("Specialization matches: $requiredStreamRaw.");
        } else {
          failedCriteria.add("Branch ($userStream) does not match required specialization: $requiredStreamRaw.");
        }
      }
    }

    // STEP 4: Final Output
    if (failedCriteria.isNotEmpty) {
      // Check if the only failures are branch-related or conditional/manual review
      final nonBranchFailures = failedCriteria.where((f) => !f.contains("Branch") && !f.contains("Profile lacks branch")).toList();
      
      if (nonBranchFailures.isEmpty) {
        // If age and base education passed, but branch failed, we need verification
        return EligibilityResult(
          status: MatchStatus.reviewRequired,
          rejectionReason: "Requires verification: Specialized stream required: $requiredStreamRaw",
          passedCriteria: passedCriteria,
          failedCriteria: failedCriteria,
        );
      }

      return EligibilityResult(
        status: MatchStatus.notEligible,
        rejectionReason: failedCriteria.first,
        passedCriteria: passedCriteria,
        failedCriteria: failedCriteria,
      );
    }

    if (isReviewRequired) {
      return EligibilityResult(
        status: MatchStatus.reviewRequired,
        rejectionReason: "Requires verification: Details unspecified in job profile.",
        passedCriteria: passedCriteria,
        failedCriteria: failedCriteria,
      );
    }

    return EligibilityResult(
      status: MatchStatus.eligible,
      passedCriteria: passedCriteria,
      failedCriteria: failedCriteria,
    );
  }

  static String _normalizeString(String? input) {
    if (input == null) return "";
    return input.toLowerCase().replaceAll(RegExp(r'[^\w\s]'), '').trim();
  }
}
