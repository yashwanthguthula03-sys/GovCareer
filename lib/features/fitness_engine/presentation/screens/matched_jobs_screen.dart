import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:careeros_mobile/features/fitness_engine/presentation/providers/matched_jobs_provider.dart';
import 'package:careeros_mobile/features/fitness_engine/presentation/widgets/job_card.dart';
import 'package:careeros_mobile/domain/eligibility/eligibility_evaluator.dart';
import 'package:careeros_mobile/features/retention/presentation/providers/user_profile_provider.dart';

abstract final class _C {
  // New GovCareer Light Theme (from Stitch HTML)
  static const Color bg = Color(0xFFFDF8F8);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFE5E2E1);
  static const Color outlineVariant = Color(0xFFC4C7C7);
  static const Color outline = Color(0xFF747878);
  
  static const Color primary = Color(0xFF000000); 
  static const Color primaryContainer = Color(0xFF1C1B1B);
  static const Color onPrimary = Color(0xFFFFFFFF);
  
  static const Color textHi = Color(0xFF1C1B1B); 
  static const Color textMid = Color(0xFF444748); 
  
  static const Color emerald = Color(0xFF248A3D); 
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onErrorContainer = Color(0xFF93000A);
}

class MatchedJobsScreen extends ConsumerStatefulWidget {
  const MatchedJobsScreen({super.key});

  @override
  ConsumerState<MatchedJobsScreen> createState() => _MatchedJobsScreenState();
}

class _MatchedJobsScreenState extends ConsumerState<MatchedJobsScreen> {
  bool _isSpecialized = false;

  @override
  Widget build(BuildContext context) {
    final baseJobs = ref.watch(matchedJobsProvider);
    final profileAsync = ref.watch(userProfileProvider);
    
    var displayJobs = baseJobs;

    if (_isSpecialized && profileAsync.value != null) {
      final profile = profileAsync.value!;
      displayJobs = baseJobs.where((job) {
        final res = EligibilityEvaluator.evaluate(profile, job);
        return res.isEligible;
      }).toList();
    }

    return Scaffold(
      backgroundColor: _C.bg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderAndSearch(),
            Expanded(
              child: displayJobs.isEmpty
                  ? _buildEmptyState()
                  : ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                      itemCount: displayJobs.length,
                      separatorBuilder: (context, index) => const SizedBox(height: 16),
                      itemBuilder: (context, index) {
                        return JobCard(job: displayJobs[index]);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderAndSearch() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back_ios, color: _C.primary, size: 20),
                padding: EdgeInsets.zero,
                alignment: Alignment.centerLeft,
                onPressed: () => Navigator.of(context).pop(),
              ),
              const Text(
                "Job Updates",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: _C.primary,
                  letterSpacing: -0.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Search Bar
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFEBE7E6).withOpacity(0.4),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: _C.outlineVariant.withOpacity(0.3)),
            ),
            child: TextField(
              style: const TextStyle(color: _C.textHi, fontSize: 16),
              decoration: InputDecoration(
                hintText: "Search opportunities...",
                hintStyle: TextStyle(color: _C.textMid.withOpacity(0.7)),
                prefixIcon: Icon(Icons.search, color: _C.textMid.withOpacity(0.8)),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Filter Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Row(
              children: [
                _buildChip(
                  label: "All Jobs",
                  isSelected: !_isSpecialized,
                  onTap: () => setState(() => _isSpecialized = false),
                ),
                _buildDivider(),
                _buildChip(
                  label: "Specialized For Me",
                  icon: Icons.auto_awesome,
                  isSelected: _isSpecialized,
                  onTap: () => setState(() => _isSpecialized = true),
                ),
                _buildDivider(),
                _buildChip(label: "10th Pass", onTap: () {}),
                _buildChip(label: "12th Pass", onTap: () {}),
                _buildChip(label: "Graduate", onTap: () {}),
                _buildChip(label: "Banking", onTap: () {}),
              ],
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      width: 1,
      height: 20,
      color: _C.outlineVariant.withOpacity(0.5),
      margin: const EdgeInsets.symmetric(horizontal: 6),
    );
  }

  Widget _buildChip({required String label, IconData? icon, bool isSelected = false, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 6, bottom: 4),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? _C.primary : _C.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: isSelected ? Colors.transparent : _C.outlineVariant.withOpacity(0.4)),
          boxShadow: const [
            BoxShadow(
              color: Color.fromRGBO(0, 0, 0, 0.02),
              blurRadius: 2,
              offset: Offset(0, 1),
            )
          ],
        ),
        child: Row(
          children: [
            if (icon != null) ...[
              Icon(icon, size: 16, color: isSelected ? _C.onPrimary : _C.primary),
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: isSelected ? _C.onPrimary : _C.textHi,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off, size: 64, color: _C.outlineVariant),
          const SizedBox(height: 16),
          const Text(
            "No opportunities found",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: _C.primary),
          ),
          const SizedBox(height: 8),
          Text(
            _isSpecialized 
                ? "No highly specialized roles found for your profile." 
                : "Try updating your profile or check back later.",
            style: const TextStyle(color: _C.textMid),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
