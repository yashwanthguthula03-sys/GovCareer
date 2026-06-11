import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:careeros_mobile/domain/models/job_entity.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:careeros_mobile/core/utils/date_formatter.dart';
import 'package:careeros_mobile/domain/engine/job_classification_engine.dart';
import 'package:careeros_mobile/features/retention/presentation/providers/user_profile_provider.dart';

abstract final class _C {
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFE5E2E1);
  static const Color outlineVariant = Color(0xFFC4C7C7);
  static const Color primary = Color(0xFF000000); 
  static const Color textHi = Color(0xFF1C1B1B); 
  static const Color textMid = Color(0xFF444748); 
  static const Color emerald = Color(0xFF248A3D); 
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onErrorContainer = Color(0xFF93000A);
}

class JobCard extends ConsumerStatefulWidget {
  final JobEntity job;

  const JobCard({
    super.key,
    required this.job,
  });

  @override
  ConsumerState<JobCard> createState() => _JobCardState();
}

class _JobCardState extends ConsumerState<JobCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final profileAsync = ref.watch(userProfileProvider);
    final profile = profileAsync.value;
    
    // We can still use the classification engine logic
    final classification = JobClassificationEngine.classify(widget.job, profile);
        
    final qualification = widget.job.eligibility.isNotEmpty && widget.job.eligibility.first.requiredDegreeType != null && widget.job.eligibility.first.requiredDegreeType!.isNotEmpty
        ? widget.job.eligibility.first.requiredDegreeType!
        : "Degree/Diploma Required";
        
    final companyName = widget.job.recruitingBody?.name ?? 'State Government';

    // Compute deadline info
    final deadlineStr = formatDeadlineDistance(widget.job.updatedDate.toIso8601String());

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          color: _C.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: _C.outlineVariant.withOpacity(0.4), width: 0.5),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(_isHovered ? 0.06 : 0.04),
              blurRadius: _isHovered ? 12 : 8,
              offset: Offset(0, _isHovered ? 4 : 2),
            )
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              HapticFeedback.lightImpact();
              context.push('/job_detail', extra: widget.job);
            },
            borderRadius: BorderRadius.circular(20),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Row: Title & Badge
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          widget.job.title,
                          style: const TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w600,
                            color: _C.primary,
                            height: 1.2,
                            letterSpacing: -0.3,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      _buildBadge(),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Subtitle: Company • Location
                  RichText(
                    text: TextSpan(
                      style: const TextStyle(fontSize: 14, color: _C.textMid, fontWeight: FontWeight.w500),
                      children: [
                        TextSpan(text: companyName),
                        TextSpan(text: " • ", style: TextStyle(color: _C.outlineVariant)),
                        const TextSpan(text: "All India"),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Qualification Pill
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF7F3F2), // surface-container-low
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: _C.outlineVariant.withOpacity(0.2), width: 0.5),
                    ),
                    child: Text(
                      qualification,
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: _C.textMid),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Divider
                  Container(height: 0.5, color: _C.outlineVariant.withOpacity(0.2)),
                  const SizedBox(height: 16),
                  // Footer: Salary & Deadline
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      _buildSalaryArea(),
                      Row(
                        children: [
                          const Icon(Icons.schedule, size: 16, color: _C.emerald),
                          const SizedBox(width: 4),
                          Text(
                            deadlineStr,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: _C.emerald,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSalaryArea() {
    // We use a mock or fallback "Refer Notification" if actual salary data doesn't exist
    return const Text(
      "Refer Notification",
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: _C.primary,
        letterSpacing: -0.5,
      ),
    );
  }

  Widget _buildBadge() {
    // Basic mock badge
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFEBE7E6), // surface-container-high
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: _C.outlineVariant.withOpacity(0.2), width: 0.5),
      ),
      child: const Text(
        "NEW",
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.bold,
          color: _C.primary,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
