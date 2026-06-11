import 'package:flutter/material.dart';
import 'package:careeros_mobile/core/theme/app_theme.dart';

class IntelligenceScoreGrid extends StatelessWidget {
  final int difficulty;
  final int competition;
  final int readiness;
  final int stability;
  final int demand;
  final int growth;
  final int aiImpact;

  const IntelligenceScoreGrid({
    super.key,
    required this.difficulty,
    required this.competition,
    required this.readiness,
    required this.stability,
    required this.demand,
    required this.growth,
    required this.aiImpact,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 2.5,
      children: [
        _buildScoreCard('Difficulty', difficulty, Colors.redAccent),
        _buildScoreCard('Competition', competition, Colors.orangeAccent),
        _buildScoreCard('Readiness', readiness, AppTheme.primaryColor),
        _buildScoreCard('Stability', stability, Colors.tealAccent),
        _buildScoreCard('Demand', demand, Colors.greenAccent),
        _buildScoreCard('Growth', growth, Colors.cyanAccent),
        _buildScoreCard('AI Impact', aiImpact, Colors.purpleAccent),
      ],
    );
  }

  Widget _buildScoreCard(String title, int score, Color highlightColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppTheme.darkSurface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.darkBorder, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title.toUpperCase(),
            style: const TextStyle(
              color: AppTheme.darkTextMid,
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                score.toString(),
                style: TextStyle(
                  color: highlightColor,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  height: 1,
                ),
              ),
              const SizedBox(width: 4),
              const Text(
                '/100',
                style: TextStyle(
                  color: AppTheme.darkTextMid,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: score / 100,
            backgroundColor: AppTheme.darkBg,
            valueColor: AlwaysStoppedAnimation<Color>(highlightColor),
            minHeight: 4,
            borderRadius: BorderRadius.circular(2),
          ),
        ],
      ),
    );
  }
}
