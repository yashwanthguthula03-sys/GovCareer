import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:careeros_mobile/features/fitness_engine/presentation/providers/matched_jobs_provider.dart';
import 'package:careeros_mobile/features/fitness_engine/presentation/screens/matched_jobs_screen.dart';

abstract final class _C {
  static const Color bg         = Color(0xFF111111);
  static const Color surface    = Color(0xFF1A1A1A);
  static const Color textHi     = Color(0xFFFFFFFF);
  static const Color textMid    = Color(0xFFA0A0A0);
  static const Color emerald    = Color(0xFF2E7B54); 
}

class EligibilityResultsScreen extends ConsumerStatefulWidget {
  const EligibilityResultsScreen({super.key});

  @override
  ConsumerState<EligibilityResultsScreen> createState() => _EligibilityResultsScreenState();
}

class _EligibilityResultsScreenState extends ConsumerState<EligibilityResultsScreen> with SingleTickerProviderStateMixin {
  int _loadingPhase = 0;
  final List<String> _loadingMessages = [
    "Analyzing Active Recruitments...",
    "Matching Eligibility...",
    "Preparing Recommendations..."
  ];

  @override
  void initState() {
    super.initState();
    _startAnimationSequence();
  }

  Future<void> _startAnimationSequence() async {
    for (int i = 0; i < 3; i++) {
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted) return;
      setState(() {
        _loadingPhase = i;
      });
      HapticFeedback.lightImpact();
    }
    
    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) return;
    setState(() {
      _loadingPhase = 3; // 3 means reveal Phase 2
    });
    HapticFeedback.heavyImpact();
  }

  @override
  Widget build(BuildContext context) {
    if (_loadingPhase < 3) {
      return _buildPhase1Loading();
    }
    return _buildPhase2Reveal();
  }

  Widget _buildPhase1Loading() {
    return Scaffold(
      backgroundColor: _C.bg,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(color: _C.emerald, strokeWidth: 3),
            const SizedBox(height: 32),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              child: Text(
                _loadingMessages[_loadingPhase],
                key: ValueKey<int>(_loadingPhase),
                style: const TextStyle(
                  color: _C.textHi,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPhase2Reveal() {
    final eligibleJobs = ref.watch(matchedJobsProvider);
    
    // Fake bucketing for demonstration as per PRD:
    // "- [X] SSC Opportunities, - [Y] Banking Opportunities"
    int sscCount = 0;
    int bankingCount = 0;
    for (var job in eligibleJobs) {
      final name = (job.recruitingBody?.name ?? '').toUpperCase();
      if (name.contains("SSC")) {
        sscCount++;
      } else if (name.contains("BANK") || name.contains("IBPS")) {
        bankingCount++;
      }
    }

    return Scaffold(
      backgroundColor: _C.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(),
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _C.emerald.withOpacity(0.1),
                ),
                child: const Icon(Icons.check_circle, size: 80, color: _C.emerald),
              ),
              const SizedBox(height: 32),
              const Text(
                "Congratulations!",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: _C.textHi),
              ),
              const SizedBox(height: 8),
              const Text(
                "Based on your profile, we found:",
                style: TextStyle(fontSize: 16, color: _C.textMid),
              ),
              const SizedBox(height: 48),
              
              _buildStatRow("$sscCount", "SSC Opportunities"),
              const SizedBox(height: 16),
              _buildStatRow("$bankingCount", "Banking Opportunities"),
              const SizedBox(height: 16),
              _buildStatRow("${eligibleJobs.length - sscCount - bankingCount}", "Other Government Roles"),
              
              const Spacer(),
              
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    HapticFeedback.lightImpact();
                    // Go to matches, then when back is pressed, go to dashboard
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const MatchedJobsScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _C.emerald,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text("View Eligible Jobs", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () {
                  context.go('/dashboard');
                },
                child: const Text("Go to Command Center", style: TextStyle(color: _C.textMid)),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatRow(String count, String label) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: _C.surface,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFF2A2A2A)),
          ),
          child: Text(
            count,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: _C.textHi),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(fontSize: 16, color: _C.textHi, fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }
}
