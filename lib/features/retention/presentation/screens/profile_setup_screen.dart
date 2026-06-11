import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:careeros_mobile/features/retention/presentation/providers/onboarding_provider.dart';
import 'package:careeros_mobile/features/retention/presentation/screens/onboarding/career_goals_screen.dart';
import 'package:careeros_mobile/features/retention/presentation/screens/onboarding/eligibility_results_screen.dart';

abstract final class _C {
  static const Color bg         = Color(0xFF111111);
  static const Color surface    = Color(0xFF1A1A1A);
  static const Color border     = Color(0xFF2A2A2A);
  static const Color textHi     = Color(0xFFFFFFFF);
  static const Color textMid    = Color(0xFFA0A0A0);
  static const Color textLo     = Color(0xFF606060);
  static const Color accent     = Color(0xFF3B82F6);
}

class ProfileSetupScreen extends ConsumerStatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  ConsumerState<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends ConsumerState<ProfileSetupScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  final int _totalPages = 6;
  
  bool _needsBranchSelection = false;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    FocusScope.of(context).unfocus();
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  Future<void> _submitProfile() async {
    final success = await ref.read(onboardingProvider.notifier).submitProfile();
    if (success && mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const EligibilityResultsScreen()),
      );
    }
    // Removed snackbar on failure for strict offline-first behavior
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _C.bg,
      appBar: AppBar(
        backgroundColor: _C.bg,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: _C.textHi),
          onPressed: () {
            if (_currentPage > 0) {
              _pageController.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
            } else {
              Navigator.pop(context);
            }
          },
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: LinearProgressIndicator(
            value: (_currentPage + 1) / _totalPages,
            backgroundColor: _C.surface,
            valueColor: const AlwaysStoppedAnimation<Color>(_C.accent),
          ),
        ),
      ),
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        onPageChanged: (idx) => setState(() => _currentPage = idx),
        children: [
          _buildPage1Intro(),
          _buildPage2DOB(),
          _buildPage3Category(),
          _buildPage4Education(),
          if (_needsBranchSelection) _buildPage4bBranch() else _buildPage5State(), // Skip branch if not needed
          if (_needsBranchSelection) _buildPage5State() else CareerGoalsScreen(onFinish: _submitProfile),
          if (_needsBranchSelection) CareerGoalsScreen(onFinish: _submitProfile), // Ensure goals is always last
        ],
      ),
    );
  }

  Widget _buildPageContainer({required String title, required String subtitle, required Widget content, Widget? bottomFixedWidget}) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 32, 24, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: _C.textHi, height: 1.2)),
                const SizedBox(height: 12),
                Text(subtitle, style: const TextStyle(fontSize: 16, color: _C.textMid)),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: content,
            ),
          ),
          if (bottomFixedWidget != null)
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: bottomFixedWidget,
            ),
        ],
      ),
    );
  }

  // --- PAGE 1: INTRO ---
  Widget _buildPage1Intro() {
    return _buildPageContainer(
      title: "Let's Build Your\nCareer Twin",
      subtitle: "Answer 6 quick questions to see exactly which government jobs you qualify for. No more guessing.",
      content: const SizedBox(
        height: 200,
        child: Center(
          child: Icon(Icons.rocket_launch, size: 100, color: _C.accent),
        ),
      ),
      bottomFixedWidget: _buildPrimaryButton("Start", _nextPage),
    );
  }

  // --- PAGE 2: DOB ---
  Widget _buildPage2DOB() {
    // Basic implementation of a calendar or date picker simulation
    return _buildPageContainer(
      title: "When were you born?",
      subtitle: "This ensures we only match you with jobs where you meet the strict age criteria.",
      content: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(color: _C.surface, borderRadius: BorderRadius.circular(16)),
        child: InkWell(
          onTap: () async {
            final date = await showDatePicker(
              context: context,
              initialDate: DateTime(2000, 1, 1),
              firstDate: DateTime(1980),
              lastDate: DateTime.now(),
            );
            if (date != null) {
              ref.read(onboardingProvider.notifier).updateDob(date.toIso8601String());
              _nextPage();
            }
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                ref.watch(onboardingProvider).dateOfBirth?.split('T').first ?? "Select Date of Birth",
                style: const TextStyle(fontSize: 18, color: _C.textHi),
              ),
              const Icon(Icons.calendar_month, color: _C.accent),
            ],
          ),
        ),
      ),
      bottomFixedWidget: ref.watch(onboardingProvider).dateOfBirth != null ? _buildPrimaryButton("Continue", _nextPage) : null,
    );
  }

  // --- PAGE 3: CATEGORY ---
  Widget _buildPage3Category() {
    final categories = ['General', 'OBC', 'SC', 'ST', 'EWS'];
    return _buildPageContainer(
      title: "What is your category?",
      subtitle: "Used for age relaxations and specific cut-offs.",
      content: _buildSelectionGrid(
        items: categories,
        selectedItem: ref.watch(onboardingProvider).category,
        onSelected: (cat) {
          ref.read(onboardingProvider.notifier).updateCategory(cat);
          Future.delayed(const Duration(milliseconds: 300), _nextPage);
        },
      ),
    );
  }

  // --- PAGE 4: EDUCATION ---
  Widget _buildPage4Education() {
    final degrees = ['10th', '12th', 'Diploma', 'B.Tech', 'B.Sc', 'BA', 'B.Com', 'Post Graduate'];
    return _buildPageContainer(
      title: "Highest Qualification",
      subtitle: "Select the highest degree you have completed or are currently pursuing.",
      content: _buildSelectionGrid(
        items: degrees,
        selectedItem: ref.watch(onboardingProvider).highestDegree,
        onSelected: (deg) {
          ref.read(onboardingProvider.notifier).updateEducation(deg);
          setState(() {
            _needsBranchSelection = ['B.Tech', 'Diploma'].contains(deg);
          });
          Future.delayed(const Duration(milliseconds: 300), _nextPage);
        },
      ),
    );
  }

  // --- PAGE 4b: BRANCH (CONDITIONAL) ---
  Widget _buildPage4bBranch() {
    final branches = ['CSE', 'ECE', 'Mechanical', 'Civil', 'Electrical', 'Other'];
    return _buildPageContainer(
      title: "Select your Branch",
      subtitle: "Certain technical jobs require specific engineering branches.",
      content: _buildSelectionGrid(
        items: branches,
        selectedItem: ref.watch(onboardingProvider).branch,
        onSelected: (br) {
          final currentDeg = ref.read(onboardingProvider).highestDegree ?? '';
          ref.read(onboardingProvider.notifier).updateEducation(currentDeg, branch: br);
          Future.delayed(const Duration(milliseconds: 300), _nextPage);
        },
      ),
    );
  }

  // --- PAGE 5: STATE ---
  Widget _buildPage5State() {
    final states = ['Andhra Pradesh', 'Telangana', 'Maharashtra', 'Delhi', 'Karnataka', 'Tamil Nadu', 'Uttar Pradesh']; // Truncated for demo
    return _buildPageContainer(
      title: "Home State",
      subtitle: "Used for state-level PSC matching.",
      content: _buildSelectionGrid(
        items: states,
        selectedItem: ref.watch(onboardingProvider).state,
        onSelected: (st) {
          ref.read(onboardingProvider.notifier).updateState(st);
          Future.delayed(const Duration(milliseconds: 300), _nextPage);
        },
      ),
    );
  }



  // --- HELPERS ---
  Widget _buildSelectionGrid({required List<String> items, String? selectedItem, required Function(String) onSelected}) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: items.map((item) {
        final isSelected = item == selectedItem;
        return GestureDetector(
          onTap: () => onSelected(item),
          child: Container(
            width: (MediaQuery.of(context).size.width - 60) / 2, // 2 columns
            padding: const EdgeInsets.symmetric(vertical: 20),
            decoration: BoxDecoration(
              color: isSelected ? _C.accent : _C.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: isSelected ? _C.accent : _C.border),
            ),
            child: Center(
              child: Text(
                item,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isSelected ? Colors.white : _C.textHi,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildPrimaryButton(String text, VoidCallback onPressed, {bool enabled = true}) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: enabled ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: _C.accent,
          foregroundColor: Colors.white,
          disabledBackgroundColor: _C.surface,
          disabledForegroundColor: _C.textLo,
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
