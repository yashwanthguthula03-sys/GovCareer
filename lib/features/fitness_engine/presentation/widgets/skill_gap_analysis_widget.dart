import 'package:flutter/material.dart';
import 'package:careeros_mobile/core/theme/app_theme.dart';

class SkillGapAnalysisWidget extends StatelessWidget {
  final List<String> missingSkills;

  const SkillGapAnalysisWidget({super.key, required this.missingSkills});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "SKILL GAP ANALYSIS",
          style: TextStyle(
            color: AppTheme.darkTextMid,
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 16),
        if (missingSkills.isEmpty)
          const Text("No critical gaps detected.", style: TextStyle(color: AppTheme.primaryColor))
        else
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: missingSkills.map((skill) => _buildGapChip(skill)).toList(),
          ),
      ],
    );
  }

  Widget _buildGapChip(String skill) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppTheme.darkBg,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.orangeAccent.withOpacity(0.5)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.warning_amber_rounded, color: Colors.orangeAccent, size: 14),
          const SizedBox(width: 8),
          Text(
            skill,
            style: const TextStyle(
              color: AppTheme.darkTextHi,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
