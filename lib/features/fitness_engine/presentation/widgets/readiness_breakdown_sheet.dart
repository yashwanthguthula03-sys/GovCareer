import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:careeros_mobile/core/theme/app_theme.dart';
import 'package:careeros_mobile/domain/models/readiness_profile.dart';

class ReadinessBreakdownSheet extends StatelessWidget {
  final ReadinessProfile profile;

  const ReadinessBreakdownSheet({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.4),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          border: Border.all(color: AppTheme.darkBorder.withOpacity(0.5)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Drag Handle
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[700],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              "Readiness Breakdown",
              style: TextStyle(color: AppTheme.darkTextHi, fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "Mathematically derived from your verified skill graph.",
              style: TextStyle(color: AppTheme.darkTextMid, fontSize: 12),
            ),
            const SizedBox(height: 24),
            _buildMetricRow("Technical Skills", profile.technicalScore, "Source: Verified Assessments & GitHub"),
            _buildMetricRow("Projects", profile.projectScore, "Source: Project Evidence Impact Scores"),
            _buildMetricRow("Problem Solving / DSA", profile.problemSolvingScore, "Source: LeetCode/HackerRank Sync"),
            _buildMetricRow("Deployment & Cloud", profile.deploymentScore, "Source: CI/CD Pipeline Telemetry"),
            _buildMetricRow("Communication", profile.communicationScore, "Source: Peer Reviews & Comm Metrics"),
            _buildMetricRow("Industry Readiness", profile.industryScore, "Source: ATS & Market Demand Align"),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricRow(String title, int score, String source) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(color: AppTheme.darkTextHi, fontSize: 14, fontWeight: FontWeight.bold),
              ),
              Text(
                "$score%",
                style: const TextStyle(color: AppTheme.primaryColor, fontSize: 14, fontWeight: FontWeight.w900),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            source,
            style: const TextStyle(color: AppTheme.darkTextMid, fontSize: 10),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: score / 100,
              backgroundColor: AppTheme.darkSurface,
              valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primaryColor),
              minHeight: 4,
            ),
          ),
        ],
      ),
    );
  }
}
