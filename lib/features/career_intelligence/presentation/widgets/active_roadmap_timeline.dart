import 'package:flutter/material.dart';
import 'package:careeros_mobile/core/theme/app_theme.dart';
import 'package:careeros_mobile/features/career_intelligence/data/models/career_intelligence_model.dart';

class ActiveRoadmapTimeline extends StatelessWidget {
  final List<CareerProgressionNode> timeline;
  final String currentRoleTitle; // e.g., "Backend Engineer"

  const ActiveRoadmapTimeline({
    super.key,
    required this.timeline,
    required this.currentRoleTitle,
  });

  @override
  Widget build(BuildContext context) {
    int currentIndex = timeline.indexWhere((node) => node.roleTitle == currentRoleTitle);
    if (currentIndex == -1) currentIndex = 0;

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: timeline.length,
      itemBuilder: (context, index) {
        final node = timeline[index];
        final isLast = index == timeline.length - 1;
        final isPast = index < currentIndex;
        final isCurrent = index == currentIndex;
        final isFuture = index > currentIndex;

        return _buildTimelineNode(node, isLast, isPast, isCurrent, isFuture);
      },
    );
  }

  Widget _buildTimelineNode(
    CareerProgressionNode node,
    bool isLast,
    bool isPast,
    bool isCurrent,
    bool isFuture,
  ) {
    final activeColor = isPast ? Colors.greenAccent : (isCurrent ? AppTheme.primaryColor : Colors.white38);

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
                  color: isCurrent ? activeColor : AppTheme.darkBg,
                  shape: BoxShape.circle,
                  border: Border.all(color: activeColor, width: 3),
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: isFuture ? Colors.white12 : activeColor.withOpacity(0.5),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 16),
          // Content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 32.0),
              child: Opacity(
                opacity: isFuture ? 0.4 : 1.0,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          node.roleTitle,
                          style: TextStyle(
                            color: isCurrent ? AppTheme.primaryColor : AppTheme.darkTextHi,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (isPast) ...[
                          const SizedBox(width: 8),
                          const Icon(Icons.check_circle, color: Colors.greenAccent, size: 16),
                        ],
                        if (isCurrent) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppTheme.primaryColor.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Text("CURRENT", style: TextStyle(color: AppTheme.primaryColor, fontSize: 8, fontWeight: FontWeight.bold)),
                          ),
                        ]
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      "Completion: ${node.completionPercentage}%",
                      style: TextStyle(
                        color: isCurrent ? AppTheme.primaryColor : AppTheme.darkTextMid,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildSubSection('SKILLS REQUIRED', node.requiredSkills.toList()),
                    const SizedBox(height: 8),
                    _buildSubSection('MISSING SKILLS', node.missingSkills.toList()),
                  ],
                ),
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
