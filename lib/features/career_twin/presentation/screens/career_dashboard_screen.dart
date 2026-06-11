// lib/features/career_twin/presentation/screens/career_dashboard_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:careeros_mobile/features/career_twin/domain/entities/career_twin_entity.dart';
import 'package:careeros_mobile/features/career_twin/presentation/controllers/career_twin_controller.dart';
import 'package:careeros_mobile/features/missions/domain/services/mission_generator.dart';
import 'package:careeros_mobile/features/ai_coach/domain/services/ai_orchestrator_service.dart';

// ─────────────────────────────────────────────────────────────────────────────
// DESIGN SYSTEM TOKENS (Minimal / Linear Aesthetic)
// ─────────────────────────────────────────────────────────────────────────────
abstract final class _C {
  static const Color bg         = Color(0xFF111111);
  static const Color surface    = Color(0xFF1A1A1A);
  static const Color border     = Color(0xFF2A2A2A);
  
  static const Color textHi     = Color(0xFFFFFFFF);
  static const Color textMid    = Color(0xFFA0A0A0);
  static const Color textLo     = Color(0xFF606060);

  static const Color emerald    = Color(0xFF2E7B54); // Muted emerald success
  static const Color emeraldBg  = Color(0xFF162B1F);
}

// ─────────────────────────────────────────────────────────────────────────────
// SCREEN
// ─────────────────────────────────────────────────────────────────────────────
class CareerDashboardScreen extends ConsumerWidget {
  const CareerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entity = ref.watch(careerTwinControllerProvider);
    final notifier = ref.read(careerTwinControllerProvider.notifier);

    return Scaffold(
      backgroundColor: _C.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 0. TRACK SWITCHER
              _TrackSwitcher(
                currentTrack: entity.targetCountry.contains('Government') ? 'GOVERNMENT' : 'SOFTWARE',
                onSwitch: notifier.switchTrack,
              ),
              const SizedBox(height: 32),

              // 1. CAREER FITNESS
              Text(
                '${entity.careerScore}',
                style: const TextStyle(
                  fontSize: 72,
                  fontWeight: FontWeight.w800,
                  color: _C.textHi,
                  letterSpacing: -2,
                  height: 1.0,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Career Fitness',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: _C.textMid,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 24),

              // 2. CAREER MOMENTUM
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: _C.emeraldBg,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white.withOpacity(0.1)),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.arrow_upward, size: 14, color: _C.emerald),
                    SizedBox(width: 4),
                    Text(
                      '+3 This Week',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: _C.emerald,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // 3. DIVIDER
              const Divider(color: _C.border, height: 1),
              const SizedBox(height: 32),

              // 4. TODAY'S MISSIONS
              const Text(
                "TODAY'S MISSIONS",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: _C.textLo,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 24),
              _DailyMissionsSection(
                twin: entity,
                onMissionCompleted: notifier.completeMission,
              ),
              const SizedBox(height: 32),

              // 5. DIVIDER
              const Divider(color: _C.border, height: 1),
              const SizedBox(height: 32),

              // 6. CURRENT STREAK
              const Row(
                children: [
                  Icon(Icons.local_fire_department, size: 20, color: _C.textHi),
                  SizedBox(width: 12),
                  Text(
                    '21 Days',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: _C.textHi,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // 7. FORECAST
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: _C.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: _C.border),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'FORECAST',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: _C.textLo,
                        letterSpacing: 1.5,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Projected: 84 in 90 Days',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: _C.textHi,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // 8. AI COACH BUTTON
              _AiCoachButton(twin: entity),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// DAILY MISSIONS WIDGET
// ─────────────────────────────────────────────────────────────────────────────
class _DailyMissionsSection extends StatefulWidget {
  const _DailyMissionsSection({
    required this.twin,
    required this.onMissionCompleted,
  });
  
  final CareerTwinEntity twin;
  final VoidCallback onMissionCompleted;

  @override
  State<_DailyMissionsSection> createState() => _DailyMissionsSectionState();
}

class _DailyMissionsSectionState extends State<_DailyMissionsSection> {
  final Map<int, bool> _completedMissions = {};

  @override
  Widget build(BuildContext context) {
    final generator = MissionGenerator();
    final missions = generator.generateDailyMissions(widget.twin);

    return Column(
      children: List.generate(missions.length, (index) {
        final isCompleted = _completedMissions[index] ?? false;
        final missionText = missions[index];
        
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              if (isCompleted) return;
              HapticFeedback.lightImpact();
              setState(() {
                _completedMissions[index] = true;
              });
              widget.onMissionCompleted();
            },
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 20, height: 20,
                  margin: const EdgeInsets.only(top: 2),
                  decoration: BoxDecoration(
                    color: isCompleted ? _C.textHi : Colors.transparent,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(
                      color: isCompleted ? _C.textHi : _C.border,
                      width: 1.5,
                    ),
                  ),
                  child: isCompleted
                      ? const Icon(Icons.check, size: 14, color: _C.bg)
                      : null,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 200),
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      color: isCompleted ? _C.textLo : _C.textHi,
                      decoration: isCompleted ? TextDecoration.lineThrough : null,
                      decorationColor: _C.textLo,
                      height: 1.5,
                    ),
                    child: Text(missionText),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// TRACK SWITCHER
// ─────────────────────────────────────────────────────────────────────────────
class _TrackSwitcher extends StatelessWidget {
  const _TrackSwitcher({required this.currentTrack, required this.onSwitch});
  final String currentTrack; // 'SOFTWARE' or 'GOVERNMENT'
  final void Function(String) onSwitch;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: _C.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: _C.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: _TrackTab(
              label: 'Software',
              isSelected: currentTrack == 'SOFTWARE',
              onTap: () => onSwitch('SOFTWARE'),
            ),
          ),
          Expanded(
            child: _TrackTab(
              label: 'Government',
              isSelected: currentTrack == 'GOVERNMENT',
              onTap: () => onSwitch('GOVERNMENT'),
            ),
          ),
        ],
      ),
    );
  }
}

class _TrackTab extends StatelessWidget {
  const _TrackTab({required this.label, required this.isSelected, required this.onTap});
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? _C.border : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: isSelected ? _C.textHi : _C.textLo,
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// AI COACH BUTTON
// ─────────────────────────────────────────────────────────────────────────────
class _AiCoachButton extends StatefulWidget {
  const _AiCoachButton({required this.twin});
  final CareerTwinEntity twin;

  @override
  State<_AiCoachButton> createState() => _AiCoachButtonState();
}

class _AiCoachButtonState extends State<_AiCoachButton> {
  bool _isLoading = false;

  Future<void> _simulateGrowth() async {
    setState(() => _isLoading = true);
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(color: Colors.white),
      ),
    );

    final orchestrator = AiOrchestratorService();
    final advice = await orchestrator.generateCareerAdvice(
      widget.twin, 
      "I want to simulate my career growth. Give me one powerful next step.",
    );

    if (!mounted) return;
    Navigator.of(context).pop(); // Close loading dialog
    setState(() => _isLoading = false);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: _C.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: _C.border),
        ),
        title: const Text('AI Coach', style: TextStyle(color: _C.textHi)),
        content: SingleChildScrollView(
          child: Text(advice, style: const TextStyle(color: _C.textMid, height: 1.5)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close', style: TextStyle(color: _C.textHi)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _isLoading ? null : _simulateGrowth,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          elevation: 0,
        ),
        child: const Text(
          'Ask AI - Simulate Growth',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}
