import 'package:flutter/material.dart';
import 'package:careeros_mobile/domain/eligibility/eligibility_result.dart';

class EligibilityBadge extends StatelessWidget {
  final EligibilityResult result;

  const EligibilityBadge({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color textColor;
    IconData iconData;
    String text;

    switch (result.status) {
      case MatchStatus.eligible:
        bgColor = const Color(0xFF2E7B54).withOpacity(0.15); // Emerald light
        textColor = const Color(0xFF34D399); // Emerald bright
        iconData = Icons.check_circle;
        text = "Eligible";
        break;
      case MatchStatus.reviewRequired:
      case MatchStatus.classificationPending:
        bgColor = const Color(0xFFB45309).withOpacity(0.15); // Amber light
        textColor = const Color(0xFFFBBF24); // Amber bright
        iconData = Icons.warning_amber_rounded;
        text = "Review Pending";
        break;
      case MatchStatus.notEligible:
        bgColor = const Color(0xFF991B1B).withOpacity(0.15); // Red light
        textColor = const Color(0xFFF87171); // Red bright
        iconData = Icons.cancel;
        text = "Not Eligible: ${result.rejectionReason ?? 'Does not meet criteria'}";
        break;
      case MatchStatus.classificationPending:
        bgColor = const Color(0xFF334155).withOpacity(0.3); // Slate dark
        textColor = const Color(0xFF94A3B8); // Slate light
        iconData = Icons.pending;
        text = "Classification Pending";
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: textColor.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(iconData, color: textColor, size: 14),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              text,
              style: TextStyle(
                color: textColor,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
