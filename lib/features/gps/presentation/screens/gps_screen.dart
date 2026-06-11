import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:careeros_mobile/features/gps/presentation/providers/gps_provider.dart';

class GPSScreen extends ConsumerWidget {
  const GPSScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Note: The generator usually creates gPSNotifierProvider for GPSNotifier
    final gpsStateAsync = ref.watch(gPSNotifierProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'CAREER ROADMAP',
          style: TextStyle(
            color: Colors.grey,
            fontSize: 14,
            letterSpacing: 3.0,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: gpsStateAsync.when(
        loading: () => const Center(child: CircularProgressIndicator(color: Color(0xFF6366F1))),
        error: (err, stack) => Center(
          child: Text('Failed to load roadmap: $err', style: const TextStyle(color: Colors.white70)),
        ),
        data: (gpsState) {
          if (gpsState == null) {
            return const Center(
              child: Text(
                'Please configure your Career Twin first.',
                style: TextStyle(color: Colors.white70),
              ),
            );
          }

          final probabilityPercent = (gpsState.probabilityOfSuccess * 100).toInt();

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // 1. Success Probability Ring
                Center(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 200,
                        height: 200,
                        child: CircularProgressIndicator(
                          value: gpsState.probabilityOfSuccess,
                          strokeWidth: 12,
                          backgroundColor: Colors.white12,
                          color: const Color(0xFF6366F1),
                          strokeCap: StrokeCap.round,
                        ),
                      ),
                      Column(
                        children: [
                          Text(
                            '$probabilityPercent%',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 48,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Success\nProbability',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white54,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.0,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                const SizedBox(height: 64),

                // 2. Vertical Timeline
                const Text(
                  'YOUR MILESTONES',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                    letterSpacing: 3.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 32),
                _TimelineNode(
                  title: 'Current State',
                  subtitle: gpsState.currentStatus,
                  isCompleted: true,
                  isLast: false,
                ),
                const _TimelineNode(
                  title: 'In Progress',
                  subtitle: 'Complete Daily Missions',
                  isCompleted: false,
                  isActive: true,
                  isLast: false,
                ),
                _TimelineNode(
                  title: 'Target Role',
                  subtitle: gpsState.targetRole,
                  isCompleted: false,
                  isLast: true,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _TimelineNode extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool isCompleted;
  final bool isActive;
  final bool isLast;

  const _TimelineNode({
    required this.title,
    required this.subtitle,
    required this.isCompleted,
    this.isActive = false,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left column: Node and vertical line
        Column(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isCompleted
                    ? const Color(0xFF16A34A) // Green
                    : isActive
                        ? const Color(0xFF6366F1) // Indigo
                        : const Color(0xFF1E1E24), // Grey
                border: Border.all(
                  color: isActive ? Colors.white : Colors.transparent,
                  width: 2,
                ),
              ),
              child: isCompleted
                  ? const Icon(Icons.check, size: 14, color: Colors.white)
                  : null,
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 60,
                color: isCompleted ? const Color(0xFF16A34A) : Colors.white12,
              ),
          ],
        ),
        const SizedBox(width: 24),
        // Right column: Content
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: isActive ? Colors.white : Colors.white54,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.0,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  color: isCompleted || isActive ? Colors.white : Colors.white38,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 32), // Spacing between nodes
            ],
          ),
        ),
      ],
    );
  }
}
