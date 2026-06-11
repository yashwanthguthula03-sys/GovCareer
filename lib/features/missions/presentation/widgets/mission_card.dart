import 'package:flutter/material.dart';
import 'package:careeros_mobile/features/core/presentation/widgets/animated_scale_button.dart';
import '../providers/mission_provider.dart';

class MissionCard extends StatelessWidget {
  final MissionItem item;
  final VoidCallback onComplete;

  const MissionCard({
    super.key,
    required this.item,
    required this.onComplete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isCompleted = item.isCompleted;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isCompleted ? theme.colorScheme.surface.withOpacity(0.5) : theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isCompleted ? theme.colorScheme.outline.withOpacity(0.3) : theme.colorScheme.outline,
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: AnimatedScaleButton(
          onTap: isCompleted ? () {} : onComplete,
          scaleDownTo: 0.98,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                // Minimal Circular Checkbox
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isCompleted ? const Color(0xFF16A34A) : Colors.transparent,
                    border: Border.all(
                      color: isCompleted ? const Color(0xFF16A34A) : theme.colorScheme.outline,
                      width: 2,
                    ),
                  ),
                  child: isCompleted
                      ? const Icon(Icons.check, size: 16, color: Colors.white)
                      : null,
                ),
                const SizedBox(width: 16),
                
                // Mission Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AnimatedDefaultTextStyle(
                        duration: const Duration(milliseconds: 300),
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: isCompleted 
                              ? theme.textTheme.labelLarge?.color?.withOpacity(0.5)
                              : theme.colorScheme.onSurface,
                          decoration: isCompleted ? TextDecoration.lineThrough : null,
                        ),
                        child: Text(item.mission.title),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '+${item.mission.pointsReward} XP',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: isCompleted ? Colors.grey : theme.primaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
