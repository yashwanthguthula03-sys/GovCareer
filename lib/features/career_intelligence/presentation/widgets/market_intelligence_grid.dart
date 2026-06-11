import 'package:flutter/material.dart';
import 'package:careeros_mobile/core/theme/app_theme.dart';
import 'package:careeros_mobile/features/career_intelligence/data/models/career_intelligence_model.dart';

class MarketIntelligenceGrid extends StatelessWidget {
  final MarketIntelligence marketData;

  const MarketIntelligenceGrid({super.key, required this.marketData});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            FractionallySizedBox(widthFactor: 0.47, child: _buildScoreItem('Demand', marketData.demandScore)),
            FractionallySizedBox(widthFactor: 0.47, child: _buildScoreItem('Competition', marketData.competitionScore)),
            FractionallySizedBox(widthFactor: 0.47, child: _buildScoreItem('AI Risk', marketData.aiRiskScore, invertColors: true)),
            FractionallySizedBox(widthFactor: 0.47, child: _buildScoreItem('Remote', marketData.remoteAvailabilityScore)),
            FractionallySizedBox(widthFactor: 0.47, child: _buildScoreItem('Salary Potential', marketData.salaryPotentialScore)),
            FractionallySizedBox(widthFactor: 0.47, child: _buildScoreItem('Stability', marketData.stabilityScore)),
          ],
        ),
        const SizedBox(height: 24),
        const Text(
          "HIRING OUTLOOK",
          style: TextStyle(
            color: AppTheme.darkTextMid,
            fontSize: 10,
            fontWeight: FontWeight.bold,
            letterSpacing: 2.0,
          ),
        ),
        const SizedBox(height: 16),
        ...marketData.regionalOutlooks.map((region) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(region.region, style: const TextStyle(color: AppTheme.darkTextHi, fontSize: 14)),
              Text(
                region.outlookStatus,
                style: const TextStyle(color: AppTheme.primaryColor, fontSize: 14, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        )),
      ],
    );
  }

  Widget _buildScoreItem(String label, int score, {bool invertColors = false}) {
    Color getScoreColor(int s) {
      if (invertColors) {
        if (s > 70) return AppTheme.danger;
        if (s > 40) return AppTheme.warning;
        return AppTheme.success;
      } else {
        if (s > 70) return AppTheme.success;
        if (s > 40) return AppTheme.warning;
        return AppTheme.danger;
      }
    }

    final color = getScoreColor(score);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppTheme.secondarySurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.darkBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label.toUpperCase(),
            style: const TextStyle(
              color: AppTheme.darkTextMid,
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Text(
                score.toString(),
                style: TextStyle(
                  color: color,
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: score / 100,
                    backgroundColor: AppTheme.darkBg,
                    valueColor: AlwaysStoppedAnimation<Color>(color),
                    minHeight: 4,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
