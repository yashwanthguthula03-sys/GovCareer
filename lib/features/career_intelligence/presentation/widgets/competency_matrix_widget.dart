import 'package:flutter/material.dart';
import 'package:careeros_mobile/core/theme/app_theme.dart';
import 'package:careeros_mobile/features/career_intelligence/data/models/career_intelligence_model.dart';

class CompetencyMatrixWidget extends StatelessWidget {
  final List<CompetencyNode> competencies;

  const CompetencyMatrixWidget({super.key, required this.competencies});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: competencies.map((competency) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    competency.skillName,
                    style: const TextStyle(
                      color: AppTheme.darkTextHi,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "${competency.currentLevel}%",
                    style: const TextStyle(
                      color: AppTheme.primaryColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              LayoutBuilder(
                builder: (context, constraints) {
                  return Stack(
                    children: [
                      // Background Track
                      Container(
                        height: 12,
                        width: constraints.maxWidth,
                        decoration: BoxDecoration(
                          color: AppTheme.darkBg,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      // Target Level Indicator
                      Container(
                        height: 12,
                        width: constraints.maxWidth * (competency.targetLevel / 100),
                        decoration: BoxDecoration(
                          color: AppTheme.secondarySurface,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: AppTheme.darkBorder),
                        ),
                      ),
                      // Current Level Fill
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 1000),
                        curve: Curves.easeOut,
                        height: 12,
                        width: constraints.maxWidth * (competency.currentLevel / 100),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Target: ${competency.targetLevel}%",
                    style: const TextStyle(color: AppTheme.darkTextMid, fontSize: 12),
                  ),
                  Text(
                    "Impact: +${competency.impactOnReadiness}%",
                    style: const TextStyle(color: AppTheme.success, fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
