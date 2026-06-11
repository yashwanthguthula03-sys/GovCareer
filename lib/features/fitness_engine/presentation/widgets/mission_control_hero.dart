import 'package:flutter/material.dart';
import 'package:careeros_mobile/core/theme/app_theme.dart';
import 'package:careeros_mobile/domain/models/readiness_profile.dart';
import 'readiness_breakdown_sheet.dart';

class MissionControlHero extends StatelessWidget {
  final String targetRole;
  final String currentStage;
  final ReadinessProfile readinessProfile;
  final String projectedReadiness;
  final double todaysImpact;

  const MissionControlHero({
    super.key,
    required this.targetRole,
    required this.currentStage,
    required this.readinessProfile,
    required this.projectedReadiness,
    required this.todaysImpact,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.darkSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.darkBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "MISSION CONTROL",
                      style: TextStyle(
                        color: AppTheme.primaryColor,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      targetRole,
                      style: const TextStyle(
                        color: AppTheme.darkTextHi,
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: AppTheme.secondarySurface,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppTheme.darkBorder),
                ),
                child: Column(
                  children: [
                    const Text(
                      "CURRENT STAGE",
                      style: TextStyle(color: AppTheme.darkTextMid, fontSize: 8, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      currentStage,
                      style: const TextStyle(color: AppTheme.darkTextHi, fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _buildMetric("Readiness", "${readinessProfile.totalScore}%", AppTheme.primaryColor),
              ),
              Container(width: 1, height: 40, color: AppTheme.darkBorder),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 24),
                  child: _buildMetric("Projected Time", projectedReadiness, AppTheme.darkTextHi),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: readinessProfile.totalScore / 100,
              backgroundColor: AppTheme.darkBg,
              valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primaryColor),
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.trending_up, color: AppTheme.success, size: 16),
                  const SizedBox(width: 8),
                  Text(
                    "Today's Impact: +$todaysImpact%",
                    style: const TextStyle(
                      color: AppTheme.success,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              GestureDetector(
                onTap: () => _showBreakdownSheet(context),
                child: const Text(
                  "View Breakdown",
                  style: TextStyle(
                    color: AppTheme.primaryColor,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showBreakdownSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => ReadinessBreakdownSheet(profile: readinessProfile),
    );
  }

  Widget _buildMetric(String label, String value, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: const TextStyle(
            color: AppTheme.darkTextMid,
            fontSize: 10,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 20,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }
}
