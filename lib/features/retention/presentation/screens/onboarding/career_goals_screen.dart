import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:careeros_mobile/features/retention/presentation/providers/onboarding_provider.dart';

abstract final class _C {
  static const Color bg         = Color(0xFF111111);
  static const Color surface    = Color(0xFF1A1A1A);
  static const Color border     = Color(0xFF2A2A2A);
  static const Color textHi     = Color(0xFFFFFFFF);
  static const Color textMid    = Color(0xFFA0A0A0);
  static const Color textLo     = Color(0xFF606060);
  static const Color accent     = Color(0xFF3B82F6);
}

class CareerGoalsScreen extends ConsumerWidget {
  final VoidCallback onFinish;

  const CareerGoalsScreen({super.key, required this.onFinish});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(onboardingProvider);
    final primaryGoal = state.primaryGoal;
    final secondaryGoals = state.secondaryGoals;

    final List<Map<String, dynamic>> goals = [
      {'id': 'SSC', 'icon': Icons.account_balance, 'subtitle': 'CGL, CHSL, MTS'},
      {'id': 'Banking', 'icon': Icons.business_center, 'subtitle': 'IBPS, SBI, RBI'},
      {'id': 'UPSC', 'icon': Icons.gavel, 'subtitle': 'CSE, NDA, CDS'},
      {'id': 'Railways', 'icon': Icons.train, 'subtitle': 'RRB NTPC, ALP, JE'},
      {'id': 'State PSC', 'icon': Icons.map, 'subtitle': 'State Exams'},
      {'id': 'Defence', 'icon': Icons.security, 'subtitle': 'AFCAT, CAPF'},
    ];

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 32, 24, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Career Goals",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: _C.textHi, height: 1.2),
                ),
                const SizedBox(height: 12),
                const Text(
                  "Select ONE primary target and any secondary targets.",
                  style: TextStyle(fontSize: 16, color: _C.textMid),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Wrap(
                spacing: 12,
                runSpacing: 12,
                children: goals.map((goalData) {
                  final id = goalData['id'] as String;
                  final isPrimary = id == primaryGoal;
                  final isSecondary = secondaryGoals.contains(id);

                  Color borderColor = _C.border;
                  Color bgColor = _C.surface;
                  Color textColor = _C.textHi;

                  if (isPrimary) {
                    borderColor = _C.accent;
                    bgColor = _C.accent.withOpacity(0.15);
                    textColor = _C.accent;
                  } else if (isSecondary) {
                    borderColor = _C.accent.withOpacity(0.5);
                    bgColor = _C.surface;
                    textColor = _C.accent.withOpacity(0.8);
                  }

                  return GestureDetector(
                    onTap: () {
                      if (primaryGoal == null) {
                        ref.read(onboardingProvider.notifier).setPrimaryGoal(id);
                      } else if (isPrimary) {
                        // Deselect primary
                        ref.read(onboardingProvider.notifier).setPrimaryGoal('');
                      } else {
                        // Toggle secondary
                        ref.read(onboardingProvider.notifier).toggleSecondaryGoal(id);
                      }
                    },
                    child: Container(
                      width: (MediaQuery.of(context).size.width - 60) / 2, // 2 columns
                      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
                      decoration: BoxDecoration(
                        color: bgColor,
                        border: Border.all(color: borderColor, width: isPrimary ? 2 : 1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(goalData['icon'] as IconData, color: textColor, size: 28),
                          const SizedBox(height: 12),
                          Text(
                            id,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: isPrimary || isSecondary ? FontWeight.bold : FontWeight.normal,
                              color: textColor,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            goalData['subtitle'] as String,
                            style: TextStyle(fontSize: 11, color: _C.textMid),
                            textAlign: TextAlign.center,
                          ),
                          if (isPrimary)
                            Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Text(
                                "PRIMARY",
                                style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: _C.accent),
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: (primaryGoal != null && primaryGoal.isNotEmpty) ? onFinish : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _C.accent,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: _C.surface,
                  disabledForegroundColor: _C.textLo,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text("Finish Profile", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
