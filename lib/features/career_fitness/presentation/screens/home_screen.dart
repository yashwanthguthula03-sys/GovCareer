import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/fitness_engine_provider.dart';
import '../../../missions/presentation/providers/mission_provider.dart';
import '../../../missions/presentation/widgets/mission_card.dart';
import 'package:careeros_mobile/features/career_fitness/data/models/career_fitness_model.dart';
import 'package:careeros_mobile/features/career_fitness/data/models/career_momentum_model.dart';
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Automatically trigger the deterministic engine sync on dashboard load
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(fitnessSyncControllerProvider.notifier).syncFitness().then((_) {
        // Refresh the local UI providers after sync completes
        ref.invalidate(currentFitnessProvider);
        ref.invalidate(currentMomentumProvider);
      });
    });
  }

  Widget _buildMomentumBadge(int weeklyDelta, ThemeData theme) {
    String label = 'Stable';
    Color bgColor = theme.colorScheme.outline;
    Color textColor = theme.colorScheme.onSurface;

    if (weeklyDelta > 5) {
      label = 'High Momentum';
      bgColor = Colors.green.withOpacity(0.2);
      textColor = Colors.greenAccent;
    } else if (weeklyDelta > 0) {
      label = 'Rising';
      bgColor = Colors.blue.withOpacity(0.2);
      textColor = Colors.lightBlueAccent;
    } else if (weeklyDelta < 0) {
      label = 'Declining';
      bgColor = Colors.red.withOpacity(0.2);
      textColor = Colors.redAccent;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final syncState = ref.watch(fitnessSyncControllerProvider);
    final fitnessAsync = ref.watch(currentFitnessProvider);
    final momentumAsync = ref.watch(currentMomentumProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              ref.read(fitnessSyncControllerProvider.notifier).syncFitness().then((_) {
                ref.invalidate(currentFitnessProvider);
                ref.invalidate(currentMomentumProvider);
              });
            },
          ),
        ],
      ),
      body: syncState.isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: () async {
                await ref.read(fitnessSyncControllerProvider.notifier).syncFitness();
                ref.invalidate(currentFitnessProvider);
                ref.invalidate(currentMomentumProvider);
              },
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Fitness Card
                    fitnessAsync.when(
                      loading: () => const Center(child: CircularProgressIndicator()),
                      error: (err, stack) => Card(
                        child: Padding(
                          padding: const EdgeInsets.all(24.0),
                          child: Text('Error loading fitness: $err', style: const TextStyle(color: Colors.red)),
                        ),
                      ),
                      data: (fitness) {
                        final score = fitness?.totalScore ?? 0;
                        return Card(
                          child: Padding(
                            padding: const EdgeInsets.all(32.0),
                            child: Column(
                              children: [
                                Text(
                                  'CAREER FITNESS',
                                  style: theme.textTheme.labelLarge?.copyWith(
                                    letterSpacing: 2.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  '$score',
                                  style: TextStyle(
                                    fontSize: 80,
                                    fontWeight: FontWeight.w800,
                                    color: theme.colorScheme.onSurface,
                                    height: 1.0,
                                    letterSpacing: -4,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '/ 100',
                                  style: theme.textTheme.labelLarge?.copyWith(fontSize: 18),
                                ),
                                const SizedBox(height: 24),
                                
                                // Momentum Badge
                                momentumAsync.when(
                                  loading: () => const SizedBox.shrink(),
                                  error: (_, __) => const SizedBox.shrink(),
                                  data: (momentum) {
                                    final delta = momentum?.weeklyDelta ?? 0;
                                    return _buildMomentumBadge(delta, theme);
                                  },
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 48),
                    
                    // Placeholder for Missions
                    Text(
                      'TODAY\'S MISSIONS',
                      style: theme.textTheme.labelLarge?.copyWith(
                        letterSpacing: 2.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    () {
                      final missionState = ref.watch(missionControllerProvider);
                      
                      return missionState.when(
                      loading: () => const Center(child: CircularProgressIndicator()),
                      error: (err, stack) => Text('Error loading missions: $err', style: const TextStyle(color: Colors.red)),
                      data: (missions) {
                        if (missions.isEmpty) {
                          return Card(
                            child: Padding(
                              padding: const EdgeInsets.all(32.0),
                              child: Center(
                                child: Column(
                                  children: [
                                    Icon(Icons.rocket_launch_outlined, size: 48, color: theme.colorScheme.outline),
                                    const SizedBox(height: 16),
                                    Text('No active missions yet.', style: theme.textTheme.labelLarge),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }

                        return Column(
                          children: missions.map((item) {
                            return MissionCard(
                              item: item,
                              onComplete: () {
                                ref.read(missionControllerProvider.notifier).completeMission(item.userMission.id);
                              },
                            );
                          }).toList(),
                        );
                      },
                    );
                  }(),
                ],
              ),
            ),
          ),
    );
  }
}
