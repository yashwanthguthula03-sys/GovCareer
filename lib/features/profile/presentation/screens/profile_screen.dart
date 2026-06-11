import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:careeros_mobile/core/theme/theme_provider.dart';
import 'package:careeros_mobile/features/auth/presentation/providers/auth_provider.dart';
import 'package:careeros_mobile/features/retention/presentation/providers/user_profile_provider.dart';

abstract final class _C {
  // GovCareer Light Theme
  static const Color bg = Color(0xFFF8F9FB);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceLow = Color(0xFFF3F4F6);
  static const Color surfaceVariant = Color(0xFFE1E2E4);
  static const Color outlineVariant = Color(0xFFC3C6D6);
  static const Color primary = Color(0xFF003D9B);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color textHi = Color(0xFF191C1E);
  static const Color textMid = Color(0xFF434654);
  static const Color secondary = Color(0xFF4F5F7B);
  static const Color tertiary = Color(0xFF004E32);
  static const Color error = Color(0xFFBA1A1A);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onErrorContainer = Color(0xFF93000A);
}

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authNotifierProvider);
    final user = authState.value;
    final profileAsync = ref.watch(userProfileProvider);
    
    // Provide a default name if userProfile fails or user doesn't have display name
    final displayName = profileAsync.value?.fullName ?? user?.email?.split('@').first ?? "Aravind Kumar";

    return Scaffold(
      backgroundColor: _C.bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "GovJob Career",
          style: TextStyle(
            color: _C.primary,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: _C.textMid),
            onPressed: () {
              // Open Settings Modal
              _showSettingsModal(context, ref);
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          children: [
            _buildHeroHeader(displayName),
            const SizedBox(height: 32),
            _buildSmartEligibilityRadar(),
            const SizedBox(height: 24),
            _buildMyApplications(),
            const SizedBox(height: 24),
            _buildUpcomingExams(),
            const SizedBox(height: 24),
            _buildSidebarCards(),
            const SizedBox(height: 60), // bottom padding
          ],
        ),
      ),
    );
  }

  void _showSettingsModal(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final isDark = themeMode == ThemeMode.dark;

    showModalBottomSheet(
      context: context,
      backgroundColor: _C.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("Settings", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: _C.textHi)),
              const SizedBox(height: 24),
              ListTile(
                leading: const Icon(Icons.dark_mode_outlined, color: _C.textMid),
                title: const Text("Dark Mode", style: TextStyle(color: _C.textHi, fontWeight: FontWeight.w500)),
                trailing: Switch(
                  value: isDark,
                  activeColor: _C.primary,
                  onChanged: (val) {
                    ref.read(themeModeProvider.notifier).setTheme(val ? ThemeMode.dark : ThemeMode.light);
                  },
                ),
              ),
              ListTile(
                leading: const Icon(Icons.logout, color: _C.error),
                title: const Text("Log Out", style: TextStyle(color: _C.error, fontWeight: FontWeight.w500)),
                onTap: () {
                  Navigator.pop(ctx);
                  ref.read(authNotifierProvider.notifier).signOut();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeroHeader(String displayName) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _C.primary.withOpacity(0.1),
                border: Border.all(color: _C.primary.withOpacity(0.2), width: 2),
              ),
              child: const Center(
                child: Icon(Icons.person, size: 50, color: _C.primary),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: _C.primary,
                shape: BoxShape.circle,
                border: Border.all(color: _C.bg, width: 2),
              ),
              padding: const EdgeInsets.all(6),
              child: const Icon(Icons.edit, size: 16, color: _C.onPrimary),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          displayName,
          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: _C.textHi),
        ),
        const SizedBox(height: 4),
        const Text(
          "B.Tech Computer Science • 24 Years Old",
          style: TextStyle(fontSize: 16, color: _C.textMid),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildPill(Icons.location_on, "New Delhi, DL"),
            const SizedBox(width: 8),
            _buildPill(Icons.school, "General Category"),
          ],
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: _C.primary,
                foregroundColor: _C.onPrimary,
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
              child: const Text("Edit Profile", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            const SizedBox(width: 12),
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                foregroundColor: _C.primary,
                side: const BorderSide(color: _C.outlineVariant),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
              child: const Text("View Resume", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        )
      ],
    );
  }

  Widget _buildPill(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: _C.surfaceVariant.withOpacity(0.5),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _C.outlineVariant.withOpacity(0.5)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: _C.textMid),
          const SizedBox(width: 4),
          Text(text, style: const TextStyle(fontSize: 12, color: _C.textMid, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildSmartEligibilityRadar() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text("Smart Eligibility", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: _C.textHi)),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: _C.primary.withOpacity(0.1),
                border: Border.all(color: _C.primary.withOpacity(0.2)),
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Text("PREMIUM", style: TextStyle(color: _C.primary, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: _C.surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: _C.outlineVariant.withOpacity(0.5)),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))],
          ),
          child: Column(
            children: [
              // Radar Rings
              SizedBox(
                height: 200,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Inner Match Score
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Text("MATCH", style: TextStyle(fontSize: 10, color: _C.textMid, letterSpacing: 1.5, fontWeight: FontWeight.w600)),
                        Text("92%", style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: _C.textHi)),
                      ],
                    ),
                    // Outer Ring (Qualification - 95%)
                    SizedBox(
                      width: 180,
                      height: 180,
                      child: CircularProgressIndicator(
                        value: 0.95,
                        strokeWidth: 8,
                        color: _C.primary,
                        backgroundColor: _C.surfaceVariant,
                      ),
                    ),
                    // Middle Ring (Age - 85%)
                    SizedBox(
                      width: 140,
                      height: 140,
                      child: CircularProgressIndicator(
                        value: 0.85,
                        strokeWidth: 8,
                        color: _C.tertiary,
                        backgroundColor: _C.surfaceVariant,
                      ),
                    ),
                    // Inner Ring (Experience - 100%)
                    SizedBox(
                      width: 100,
                      height: 100,
                      child: CircularProgressIndicator(
                        value: 1.0,
                        strokeWidth: 8,
                        color: _C.secondary,
                        backgroundColor: _C.surfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              
              // Insights
              _buildInsightRow(_C.primary, "Qualification", "Matched", "B.Tech CS aligns with 95% of technical roles.", false),
              const SizedBox(height: 16),
              _buildInsightRow(_C.tertiary, "Age Window", "ACTION REQUIRED", "4 years remaining for General Category UPSC/PSC.", true),
              const SizedBox(height: 16),
              _buildInsightRow(_C.secondary, "State Eligibility", "Verified", "Domicile (Delhi) active for local reservations.", false),
              
              const SizedBox(height: 24),
              // Warning banner
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: _C.errorContainer.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: _C.error.withOpacity(0.2)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.warning_amber_rounded, color: _C.error, size: 20),
                    const SizedBox(width: 12),
                    Expanded(
                      child: RichText(
                        text: const TextSpan(
                          style: TextStyle(color: _C.onErrorContainer, fontSize: 13),
                          children: [
                            TextSpan(text: "Missing "),
                            TextSpan(text: "GATE Score", style: TextStyle(fontWeight: FontWeight.bold)),
                            TextSpan(text: " for PSU direct recruitment eligibility."),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInsightRow(Color color, String title, String status, String desc, bool isWarning) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 4),
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: _C.textHi)),
                  Text(
                    status, 
                    style: TextStyle(
                      fontSize: 10, 
                      fontWeight: FontWeight.bold, 
                      color: isWarning ? _C.error : _C.textMid,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(desc, style: const TextStyle(fontSize: 13, color: _C.textMid)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMyApplications() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text("My Applications", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: _C.textHi)),
            TextButton(
              onPressed: () {},
              child: const Text("View All", style: TextStyle(color: _C.primary, fontWeight: FontWeight.w600)),
            ),
          ],
        ),
        _buildAppCard(
          "Junior Engineer (IT)", 
          "Railway Recruitment Board (RRB)", 
          "Shortlisted", 
          Icons.train, 
          Colors.blue[100]!, 
          "12 Oct, 2026", 
          "Document Verification (25 Nov)",
          isSuccess: true,
        ),
        const SizedBox(height: 12),
        _buildAppCard(
          "Probationary Officer (PO)", 
          "State Bank of India (SBI)", 
          "Under Review", 
          Icons.account_balance, 
          Colors.indigo[100]!, 
          "28 Oct, 2026", 
          "Awaiting preliminary exam dates.",
          isSuccess: false,
        ),
      ],
    );
  }

  Widget _buildAppCard(String title, String org, String status, IconData icon, Color iconBg, String appliedDate, String nextStep, {required bool isSuccess}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _C.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _C.outlineVariant.withOpacity(0.5)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(12)),
                child: Icon(icon, color: _C.primary),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: _C.textHi)),
                    Text(org, style: const TextStyle(fontSize: 13, color: _C.textMid)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: isSuccess ? _C.tertiary.withOpacity(0.1) : _C.secondary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(isSuccess ? Icons.check_circle : Icons.pending, size: 14, color: isSuccess ? _C.tertiary : _C.secondary),
                    const SizedBox(width: 4),
                    Text(status, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: isSuccess ? _C.tertiary : _C.secondary)),
                  ],
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(),
          ),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Applied On", style: TextStyle(fontSize: 12, color: _C.textMid)),
                    Text(appliedDate, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: _C.textHi)),
                  ],
                ),
              ),
              Expanded(
                flex: 2,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: _C.surfaceLow,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Next Step", style: TextStyle(fontSize: 12, color: _C.textMid)),
                      Text(nextStep, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: _C.textHi)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildUpcomingExams() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Upcoming Exams", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: _C.textHi)),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: _C.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: _C.outlineVariant.withOpacity(0.5)),
          ),
          child: Column(
            children: [
              _buildExamRow("Nov", "25", "RRB JE Document Verification", "10:00 AM • Regional Office, Delhi", isPrimary: true),
              const Padding(padding: EdgeInsets.symmetric(vertical: 12), child: Divider()),
              _buildExamRow("Dec", "12", "SSC CGL Tier-1 Exam", "Admit cards release on Dec 1", isPrimary: false),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildExamRow(String month, String day, String title, String desc, {required bool isPrimary}) {
    return Row(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: isPrimary ? _C.primary : _C.surfaceVariant,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(month, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: isPrimary ? _C.onPrimary.withOpacity(0.9) : _C.textMid)),
              Text(day, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: isPrimary ? _C.onPrimary : _C.textHi)),
            ],
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: _C.textHi)),
              const SizedBox(height: 4),
              Row(
                children: [
                  Icon(Icons.schedule, size: 14, color: _C.textMid),
                  const SizedBox(width: 4),
                  Expanded(child: Text(desc, style: const TextStyle(fontSize: 12, color: _C.textMid))),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSidebarCards() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: _C.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: _C.outlineVariant.withOpacity(0.5)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.bookmark, color: _C.primary, size: 20),
                      SizedBox(width: 8),
                      Text("Saved Jobs", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: _C.textHi)),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(color: _C.surfaceVariant, borderRadius: BorderRadius.circular(6)),
                    child: const Text("3", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text("Assistant Section Officer", style: TextStyle(fontWeight: FontWeight.w600, color: _C.textHi)),
              const Text("SSC • Closes in 2 days", style: TextStyle(fontSize: 12, color: _C.error)),
              const Padding(padding: EdgeInsets.symmetric(vertical: 8), child: Divider()),
              const Text("Scientist 'B'", style: TextStyle(fontWeight: FontWeight.w600, color: _C.textHi)),
              const Text("NIC / MeitY • Last date: 15 Dec", style: TextStyle(fontSize: 12, color: _C.tertiary)),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: _C.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: _C.outlineVariant.withOpacity(0.5)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: const [
                  Icon(Icons.folder_open, color: _C.secondary, size: 20),
                  SizedBox(width: 8),
                  Text("DigiLocker Sync", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: _C.textHi)),
                ],
              ),
              const SizedBox(height: 12),
              const Text("Your core documents are synced and ready for instant application filling.", style: TextStyle(fontSize: 13, color: _C.textMid)),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _buildDocTag("Aadhaar"),
                  _buildDocTag("10th Marksheet"),
                  _buildDocTag("B.Tech Degree"),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDocTag(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: _C.primary.withOpacity(0.05),
        border: Border.all(color: _C.primary.withOpacity(0.1)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.verified, size: 14, color: _C.primary),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(fontSize: 12, color: _C.primary, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
