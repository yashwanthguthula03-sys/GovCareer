import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:careeros_mobile/domain/models/job_entity.dart';
import 'package:careeros_mobile/providers/timeline_engine_provider.dart';
import 'package:careeros_mobile/providers/user_tracking_provider.dart';
import 'package:careeros_mobile/domain/models/lifecycle_event_model.dart';
import 'package:intl/intl.dart';

abstract final class _C {
  static const Color surface    = Color(0xFF1A1A1A);
  static const Color border     = Color(0xFF2A2A2A);
  static const Color textHi     = Color(0xFFFFFFFF);
  static const Color textMid    = Color(0xFFA0A0A0);
  static const Color textLo     = Color(0xFF606060);
  static const Color emerald    = Color(0xFF2E7B54); 
  static const Color emeraldBg  = Color(0xFF162B1F);
}

class TrackedJobCard extends ConsumerWidget {
  final JobEntity job;

  const TrackedJobCard({super.key, required this.job});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Component-level resolving of the timeline engine
    final timelineAsync = ref.watch(timelineEngineProvider(job.id));

    return Container(
      margin: const EdgeInsets.only(bottom: 16.0),
      decoration: BoxDecoration(
        color: _C.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _C.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        job.recruitingBody?.name ?? 'Unknown',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: _C.textMid,
                          letterSpacing: 1.0,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        job.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: _C.textHi,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
                // Optimistic Untrack Button
                IconButton(
                  icon: const Icon(Icons.bookmark, color: _C.emerald),
                  tooltip: 'Untrack',
                  onPressed: () {
                    HapticFeedback.lightImpact();
                    ref.read(userTrackingProvider.notifier).toggleTracking(job.id, isTracking: false);
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Divider(color: _C.border, height: 1),
            const SizedBox(height: 16),
            
            // Render specific timeline injection logic
            timelineAsync.when(
              loading: () => _buildSkeletonStatus(),
              error: (err, stack) => Text('Failed to load status', style: TextStyle(color: Colors.red.withOpacity(0.8))),
              data: (nodes) {
                TimelineNode? displayNode;
                
                // Try to find exact current node
                try {
                  displayNode = nodes.firstWhere((n) => n.isCurrent);
                } catch (_) {
                  // Fallback to next upcoming
                  try {
                    displayNode = nodes.firstWhere((n) => n.state == EventState.upcoming);
                  } catch (_) {
                    displayNode = null;
                  }
                }
                
                if (displayNode == null) {
                   return const Row(
                    children: [
                      Icon(Icons.check_circle, color: _C.textLo, size: 16),
                      SizedBox(width: 8),
                      Text("Recruitment Cycle Complete", style: TextStyle(color: _C.textLo, fontSize: 13, fontWeight: FontWeight.w500)),
                    ],
                  );
                }

                return _buildCurrentStatusBadge(displayNode);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentStatusBadge(TimelineNode node) {
    String timeContext = '';
    if (node.event.endDate != null) {
      final days = node.event.endDate!.difference(DateTime.now()).inDays;
      if (days >= 0) {
        timeContext = ' ($days Days left)';
      } else {
        timeContext = ' (Passed)';
      }
    } else if (node.event.startDate != null) {
      final days = node.event.startDate!.difference(DateTime.now()).inDays;
      if (days > 0) {
        timeContext = ' (Starts in $days Days)';
      }
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: _C.emeraldBg.withOpacity(0.5),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: _C.emerald.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: _C.emerald,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: _C.emerald, blurRadius: 4, spreadRadius: 0.5),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: RichText(
              text: TextSpan(
                text: 'Current Stage: ',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: _C.textMid,
                ),
                children: [
                  TextSpan(
                    text: '${node.event.stageName}$timeContext',
                    style: const TextStyle(
                      color: _C.emerald,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkeletonStatus() {
    return Row(
      children: [
        Container(
          width: 8, height: 8,
          decoration: BoxDecoration(color: _C.border, shape: BoxShape.circle),
        ),
        const SizedBox(width: 12),
        Container(
          height: 14, width: 200,
          decoration: BoxDecoration(color: _C.border, borderRadius: BorderRadius.circular(4)),
        ),
      ],
    );
  }
}
