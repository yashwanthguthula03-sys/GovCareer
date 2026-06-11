import 'package:flutter/material.dart';
import 'package:careeros_mobile/core/theme/app_theme.dart';
import 'package:careeros_mobile/features/career_intelligence/data/models/career_intelligence_model.dart';

class ProgressionTimeline extends StatelessWidget {
  final List<CareerProgressionNode> timeline;

  const ProgressionTimeline({super.key, required this.timeline});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: timeline.length,
      itemBuilder: (context, index) {
        final node = timeline[index];
        final isLast = index == timeline.length - 1;
        return _buildTimelineNode(node, isLast);
      },
    );
  }

  Widget _buildTimelineNode(CareerProgressionNode node, bool isLast) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Timeline line and dot
          Column(
            children: [
              Container(
                width: 16,
                height: 16,
                margin: const EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: AppTheme.darkBg,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppTheme.primaryColor, width: 3),
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: AppTheme.primaryColor.withOpacity(0.3),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 16),
          // Content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 32.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    node.roleTitle,
                    style: const TextStyle(
                      color: AppTheme.darkTextHi,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildSubSection('SKILLS REQUIRED', node.skillRequirements),
                  const SizedBox(height: 8),
                  _buildSubSection('LEADERSHIP EXPECTATIONS', node.leadershipExpectations),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubSection(String title, List<String> items) {
    if (items.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: AppTheme.darkTextMid,
            fontSize: 10,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: items.map((item) => Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppTheme.darkSurface,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: AppTheme.darkBorder),
            ),
            child: Text(
              item,
              style: const TextStyle(
                color: AppTheme.darkTextHi,
                fontSize: 12,
              ),
            ),
          )).toList(),
        ),
      ],
    );
  }
}
