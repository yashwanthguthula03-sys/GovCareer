import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/career_twin_form_provider.dart';
import 'career_twin_setup_screen.dart';

class GoalSelectionScreen extends ConsumerWidget {
  const GoalSelectionScreen({super.key});

  void _selectTrack(BuildContext context, WidgetRef ref, String track) {
    ref.read(careerTwinFormProvider.notifier).updateTwin(targetRole: track);
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const CareerTwinSetupScreen()),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final tracks = [
      {'title': 'Software Engineering', 'icon': Icons.code, 'desc': 'Backend, Frontend, Full Stack'},
      {'title': 'Government Jobs', 'icon': Icons.account_balance, 'desc': 'UPSC, SSC, Banking'},
      {'title': 'Data Science', 'icon': Icons.data_exploration, 'desc': 'Analytics, ML, AI'},
      {'title': 'Product Management', 'icon': Icons.dashboard, 'desc': 'Strategy, Agile, Leadership'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Your Path'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'What is your ultimate career goal?',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: colors.onSurface,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'We will tailor your Career Twin to optimize for this specific track.',
              style: theme.textTheme.labelLarge?.copyWith(fontSize: 16),
            ),
            const SizedBox(height: 32),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.85,
                ),
                itemCount: tracks.length,
                itemBuilder: (context, index) {
                  final track = tracks[index];
                  return InkWell(
                    onTap: () => _selectTrack(context, ref, track['title'] as String),
                    borderRadius: BorderRadius.circular(16),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: colors.primary.withOpacity(0.1),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(track['icon'] as IconData, color: colors.primary, size: 32),
                            ),
                            const Spacer(),
                            Text(
                              track['title'] as String,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: colors.onSurface,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              track['desc'] as String,
                              style: theme.textTheme.labelLarge?.copyWith(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
