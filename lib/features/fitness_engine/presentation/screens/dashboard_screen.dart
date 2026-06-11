import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ─── Design tokens (Stitch) ──────────────────────────────────────────────────
abstract final class _C {
  static const Color bg                   = Color(0xFFF8F9FB);
  static const Color surfaceLowest        = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow  = Color(0xFFF3F4F6);
  static const Color surfaceContainer     = Color(0xFFEDEEF0);
  static const Color surfaceContainerHigh = Color(0xFFE7E8EA);
  static const Color surfaceVariant       = Color(0xFFE1E2E4);
  static const Color outlineVariant       = Color(0xFFC3C6D6);
  static const Color outline              = Color(0xFF737685);
  static const Color primary              = Color(0xFF003D9B);
  static const Color primaryContainer     = Color(0xFF0052CC);
  static const Color primaryFixed         = Color(0xFFDAE2FF);
  static const Color primaryFixedDim      = Color(0xFFB2C5FF);
  static const Color onPrimary            = Color(0xFFFFFFFF);
  static const Color onPrimaryFixed       = Color(0xFF001848);
  static const Color secondary            = Color(0xFF4F5F7B);
  static const Color secondaryFixed       = Color(0xFFD6E3FF);
  static const Color onSecondaryFixed     = Color(0xFF091C35);
  static const Color textHi               = Color(0xFF191C1E);
  static const Color textMid              = Color(0xFF434654);
  static const Color errorContainer       = Color(0xFFFFDAD6);
  static const Color onErrorContainer     = Color(0xFF93000A);
  static const Color error                = Color(0xFFBA1A1A);
  static const Color amberContainer       = Color(0xFFFEF3C7);
  static const Color onAmber              = Color(0xFF78350F);
}

// ─── All 18 Indian Govt Job Sectors ─────────────────────────────────────────
class _Sector {
  final String key;
  final String label;
  final IconData icon;
  final Color accent;
  _Sector(this.key, this.label, this.icon, this.accent);
}

final _allSectors = [
  _Sector('all',       'All',              Icons.grid_view_rounded,      _C.primaryContainer),
  _Sector('railway',   'Railway (RRB)',     Icons.train,                  const Color(0xFF1565C0)),
  _Sector('banking',   'Banking',          Icons.account_balance,        const Color(0xFF1B5E20)),
  _Sector('ssc',       'SSC',              Icons.assignment_ind,         const Color(0xFF4A148C)),
  _Sector('upsc',      'UPSC',             Icons.gavel,                  const Color(0xFF880E4F)),
  _Sector('defense',   'Defense',          Icons.military_tech,          const Color(0xFF1A237E)),
  _Sector('police',    'Police',           Icons.local_police,           const Color(0xFF006064)),
  _Sector('teaching',  'Teaching',         Icons.school,                 const Color(0xFF01579B)),
  _Sector('statepsc',  'State PSC',        Icons.location_city,          const Color(0xFF33691E)),
  _Sector('medical',   'Medical',          Icons.local_hospital,         const Color(0xFFC62828)),
  _Sector('psu',       'PSU Jobs',         Icons.factory,                const Color(0xFF4E342E)),
  _Sector('research',  'Research',         Icons.science,                const Color(0xFF311B92)),
  _Sector('it',        'IT / Tech',        Icons.computer,               const Color(0xFF006064)),
  _Sector('forest',    'Forest / Agri',    Icons.park,                   const Color(0xFF1B5E20)),
  _Sector('insurance', 'Insurance',        Icons.verified_user,          const Color(0xFF37474F)),
  _Sector('judicial',  'Judiciary',        Icons.balance,                const Color(0xFF6D4C41)),
  _Sector('postal',    'Postal',           Icons.mail_outline,           const Color(0xFFBF360C)),
  _Sector('municipal', 'Municipal',        Icons.apartment,              const Color(0xFF4527A0)),
];

// ─── All Qualifications ──────────────────────────────────────────────────────
class _Qual {
  final String key;
  final String label;
  final String sublabel;
  final IconData icon;
  _Qual(this.key, this.label, this.sublabel, this.icon);
}

final _allQuals = [
  _Qual('10th',    '10th Pass',         'Matric / SSLC',          Icons.looks_one_outlined),
  _Qual('12th',    '12th Pass',         'Intermediate / HSC',     Icons.looks_two_outlined),
  _Qual('iti',     'ITI / Diploma',     'Trade Certificate',      Icons.handyman_outlined),
  _Qual('grad',    'Graduate',          'Any Stream (BA/BSc/BCom)',Icons.school_outlined),
  _Qual('btech',   'B.Tech / BE',       'Engineering Degree',     Icons.precision_manufacturing_outlined),
  _Qual('mbbs',    'MBBS / Medical',    'Medical Degree',         Icons.medical_services_outlined),
  _Qual('law',     'Law (LLB)',         'Legal Degree',           Icons.balance_outlined),
  _Qual('ca',      'CA / ICWA / CS',    'Professional Course',    Icons.calculate_outlined),
  _Qual('pg',      'Post Graduate',     'MA / MSc / MBA / MCA',   Icons.workspace_premium_outlined),
  _Qual('phd',     'Ph.D',              'Doctoral Research',      Icons.biotech_outlined),
];

// ─── All 36 States/UTs ──────────────────────────────────────────────────────
const _allStates = [
  ('Delhi',             'Delhi NCT',       '240+'),
  ('Uttar Pradesh',     'UP',              '890+'),
  ('Maharashtra',       'Maharashtra',     '450+'),
  ('Karnataka',         'Karnataka',       '320+'),
  ('Bihar',             'Bihar',           '560+'),
  ('Rajasthan',         'Rajasthan',       '310+'),
  ('West Bengal',       'West Bengal',     '380+'),
  ('Tamil Nadu',        'Tamil Nadu',      '290+'),
  ('Gujarat',           'Gujarat',         '270+'),
  ('Madhya Pradesh',    'MP',              '340+'),
  ('Andhra Pradesh',    'Andhra',          '210+'),
  ('Telangana',         'Telangana',       '180+'),
  ('Kerala',            'Kerala',          '160+'),
  ('Haryana',           'Haryana',         '200+'),
  ('Punjab',            'Punjab',          '150+'),
  ('Odisha',            'Odisha',          '175+'),
  ('Assam',             'Assam',           '130+'),
  ('Jharkhand',         'Jharkhand',       '145+'),
  ('Chhattisgarh',      'Chhattisgarh',    '120+'),
  ('Himachal Pradesh',  'HP',              '100+'),
  ('Uttarakhand',       'Uttarakhand',     '110+'),
  ('Jammu & Kashmir',   'J&K',             '95+'),
  ('Goa',               'Goa',             '40+'),
  ('All India',         'All India',       '1,200+'),
];

// ─── Upcoming Exams ───────────────────────────────────────────────────────────
class _Exam {
  final String name;
  final String body;
  final String date;
  final int daysLeft;
  final Color accent;
  _Exam(this.name, this.body, this.date, this.daysLeft, this.accent);
}

final _upcomingExams = [
  _Exam('SSC CGL Tier I',     'Staff Selection Commission',    'Jul 14 - Aug 11, 2025', 12,  const Color(0xFF4A148C)),
  _Exam('IBPS PO Pre',        'IBPS',                          'Oct 4 - 5, 2025',       97,  const Color(0xFF1B5E20)),
  _Exam('RRB NTPC CBT-I',     'Railway Recruitment Board',     'Sep 1, 2025',           65,  const Color(0xFF1565C0)),
  _Exam('UPSC CSE Pre',       'Union Public Service Comm.',    'May 25, 2025',          320, const Color(0xFF880E4F)),
  _Exam('SBI PO Pre',         'State Bank of India',           'Aug 2, 2025',           43,  const Color(0xFF1B5E20)),
  _Exam('CTET Paper I & II',  'Central Board of Education',    'Dec 14, 2025',          177, const Color(0xFF01579B)),
];

// ─── Quick Stats ──────────────────────────────────────────────────────────────
const _quickStats = [
  (Icons.work_outline, '12,483', 'Active Jobs'),
  (Icons.fiber_new,     '348',   'Added Today'),
  (Icons.timer_outlined,'89',    'Closing Soon'),
  (Icons.location_on,   '24',    'States Active'),
];

// ════════════════════════════════════════════════════════════════════════════════
// DashboardScreen
// ════════════════════════════════════════════════════════════════════════════════
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});
  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _fadeCtrl;
  late Animation<double> _fadeAnim;

  int _selectedSector    = 0;
  int _selectedQual      = -1; // -1 = none selected
  String? _selectedState;
  final _searchCtrl      = TextEditingController();
  bool _searchFocused    = false;

  @override
  void initState() {
    super.initState();
    _fadeCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
    _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOut);
    _fadeCtrl.forward();
  }

  @override
  void dispose() {
    _fadeCtrl.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _C.bg,
      body: FadeTransition(
        opacity: _fadeAnim,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            _buildAppBar(),
            SliverToBoxAdapter(child: _buildBody()),
          ],
        ),
      ),
    );
  }

  // ── App Bar ──────────────────────────────────────────────────────────────────
  Widget _buildAppBar() {
    return SliverAppBar(
      backgroundColor: _C.bg,
      pinned: true,
      elevation: 0,
      scrolledUnderElevation: 1,
      surfaceTintColor: _C.bg,
      toolbarHeight: 64,
      flexibleSpace: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(color: _C.bg.withValues(alpha: 0.9)),
        ),
      ),
      title: Row(
        children: [
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _C.outlineVariant,
              border: Border.all(color: _C.surfaceContainerHigh, width: 2),
            ),
            clipBehavior: Clip.hardEdge,
            child: Image.network(
              'https://lh3.googleusercontent.com/aida-public/AB6AXuC4S5M775f8R9JFr2Ok8ITp250sYk-bz_WjIE3j93XoYJTUkNRAAgoAYGECzk_o055QOy9BzesjXlmU9_jQhiBnQipnn_7nGjLPIff8q75cIoPDiNi54nP2DgXxlfFLm7MG6CBKnapjVSdFV5RG3uSmonxfuARk0H0LIv40Cge5imvoCrVqe4gQZwI07uhAZlpXLn8TOOf00rwlBDdWRQycsqcgqe9kCMpa0HP4AEzk4Eas4Tb31nGomQvq51d5dWhrt5MXt6efKbHx',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const Icon(Icons.person, color: Colors.white),
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: const [
              Text('Hello, Aravind 👋',
                  style: TextStyle(fontFamily: 'Inter', fontSize: 11,
                      fontWeight: FontWeight.w600, color: _C.textMid, letterSpacing: 0.4)),
              Text('GovJob Career',
                  style: TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 20,
                      fontWeight: FontWeight.w700, color: _C.primary, letterSpacing: -0.3)),
            ],
          ),
          const Spacer(),
          _buildNotificationBell(),
        ],
      ),
    );
  }

  Widget _buildNotificationBell() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        GestureDetector(
          onTap: () => HapticFeedback.lightImpact(),
          child: Container(
            width: 40, height: 40,
            decoration: BoxDecoration(color: _C.surfaceContainer, shape: BoxShape.circle),
            child: const Icon(Icons.notifications_outlined, color: _C.textMid, size: 22),
          ),
        ),
        Positioned(
          top: 8, right: 8,
          child: Container(
            width: 8, height: 8,
            decoration: BoxDecoration(
              color: _C.error, shape: BoxShape.circle,
              border: Border.all(color: _C.bg, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }

  // ── Body ─────────────────────────────────────────────────────────────────────
  Widget _buildBody() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          _buildDisclaimer(),
          const SizedBox(height: 20),
          _buildSearchRow(),
          const SizedBox(height: 24),
          _buildQuickStats(),
          const SizedBox(height: 32),
          // ── Active Filters Summary ──
          if (_selectedQual >= 0 || _selectedState != null)
            _buildActiveFilters(),
          if (_selectedQual >= 0 || _selectedState != null)
            const SizedBox(height: 20),
          // ── Sectors ──
          _buildSectionTitle('Browse by Sector'),
          const SizedBox(height: 14),
          _buildSectorGrid(),
          const SizedBox(height: 32),
          // ── Qualifications ──
          _buildSectionTitle('Filter by Qualification'),
          const SizedBox(height: 14),
          _buildQualificationChips(),
          const SizedBox(height: 32),
          // ── States ──
          _buildSectionTitle('Browse by State', trailing: 'View All', onTrailing: _showStateSheet),
          const SizedBox(height: 14),
          _buildStateScroll(),
          const SizedBox(height: 32),
          // ── Upcoming Exams ──
          _buildSectionTitle('Upcoming Exams 📅', trailing: 'Calendar', onTrailing: () {}),
          const SizedBox(height: 14),
          _buildExamCalendar(),
          const SizedBox(height: 32),
          // ── Featured Opportunities ──
          _buildSectionTitle('Featured Opportunities', trailing: 'See All', onTrailing: () {}),
          const SizedBox(height: 14),
          _buildFeaturedCard(
            orgAbbr: 'RRB', title: 'Assistant Loco Pilot (ALP)',
            org: 'Railway Recruitment Board', location: 'All India',
            salary: 'Level 2 (₹19,900)', urgency: 'Ends in 5 days',
            vacancies: '5,696', isUrgent: true, isBookmarked: false,
          ),
          const SizedBox(height: 14),
          _buildFeaturedCard(
            orgAbbr: 'IBPS', title: 'Probationary Officer (PO)',
            org: 'Institute of Banking Personnel', location: 'Various',
            salary: '₹36,000 – ₹63,840', urgency: null,
            vacancies: '3,049', isUrgent: false, isBookmarked: true,
          ),
          const SizedBox(height: 14),
          _buildFeaturedCard(
            orgAbbr: 'SSC', title: 'Combined Graduate Level',
            org: 'Staff Selection Commission', location: 'All India',
            salary: 'Grade Pay ₹4,200', urgency: 'Ends in 22 days',
            vacancies: '17,727', isUrgent: false, isBookmarked: false,
          ),
          const SizedBox(height: 32),
          // ── Bento – Prep + Alerts ──
          _buildBentoSection(),
          const SizedBox(height: 32),
          // ── Profile Completion CTA ──
          _buildProfileCta(),
          const SizedBox(height: 100),
        ],
      ),
    );
  }

  // ── Disclaimer ───────────────────────────────────────────────────────────────
  Widget _buildDisclaimer() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: _C.surfaceContainerLow,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _C.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline, color: _C.outline, size: 16),
          const SizedBox(width: 10),
          Expanded(
            child: RichText(
              text: const TextSpan(
                style: TextStyle(fontFamily: 'Inter', fontSize: 11.5, color: _C.textMid, height: 1.5),
                children: [
                  TextSpan(text: 'Disclaimer: ', style: TextStyle(fontWeight: FontWeight.bold, color: _C.textHi)),
                  TextSpan(text: 'GovJob Career is an independent aggregator. Not affiliated with any government agency. Verify details at official portals before applying.'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Search + Filter ──────────────────────────────────────────────────────────
  Widget _buildSearchRow() {
    return Row(
      children: [
        Expanded(
          child: Focus(
            onFocusChange: (f) => setState(() => _searchFocused = f),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              decoration: BoxDecoration(
                color: _C.surfaceLowest,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: _searchFocused ? _C.primaryContainer : _C.outlineVariant.withValues(alpha: 0.5),
                  width: _searchFocused ? 2 : 1,
                ),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 16, offset: const Offset(0, 4))],
              ),
              child: TextField(
                controller: _searchCtrl,
                style: const TextStyle(fontFamily: 'Hanken Grotesk', color: _C.textHi, fontSize: 15),
                decoration: InputDecoration(
                  hintText: 'Search jobs, exams, departments...',
                  hintStyle: TextStyle(fontFamily: 'Hanken Grotesk',
                      color: _C.textMid.withValues(alpha: 0.55), fontSize: 14),
                  prefixIcon: const Icon(Icons.search, color: _C.outline, size: 20),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        // Advanced Filter FAB
        _TapScale(
          onTap: _showAdvancedFilterSheet,
          child: Container(
            width: 52, height: 52,
            decoration: BoxDecoration(
              color: (_selectedQual >= 0 || _selectedState != null)
                  ? _C.primaryContainer
                  : _C.surfaceLowest,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: (_selectedQual >= 0 || _selectedState != null)
                    ? Colors.transparent
                    : _C.outlineVariant.withValues(alpha: 0.5),
              ),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 12)],
            ),
            child: Icon(
              Icons.tune,
              color: (_selectedQual >= 0 || _selectedState != null) ? Colors.white : _C.textMid,
              size: 22,
            ),
          ),
        ),
      ],
    );
  }

  // ── Quick Stats Row ──────────────────────────────────────────────────────────
  Widget _buildQuickStats() {
    return Row(
      children: _quickStats.map((s) {
        final (icon, count, label) = s;
        return Expanded(
          child: Container(
            margin: EdgeInsets.only(
                right: _quickStats.indexOf(s) < _quickStats.length - 1 ? 8 : 0),
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
            decoration: BoxDecoration(
              color: _C.surfaceLowest,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: _C.outlineVariant.withValues(alpha: 0.3)),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 2))],
            ),
            child: Column(
              children: [
                Icon(icon, size: 18, color: _C.primaryContainer),
                const SizedBox(height: 4),
                Text(count,
                    style: const TextStyle(fontFamily: 'Hanken Grotesk', fontWeight: FontWeight.w800,
                        fontSize: 16, color: _C.textHi, letterSpacing: -0.5)),
                Text(label,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontFamily: 'Inter', fontSize: 9.5,
                        color: _C.textMid, fontWeight: FontWeight.w600, letterSpacing: 0.2)),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  // ── Active Filters ───────────────────────────────────────────────────────────
  Widget _buildActiveFilters() {
    final chips = <Widget>[];
    if (_selectedQual >= 0) {
      chips.add(_activeChip(
        _allQuals[_selectedQual].label,
        onRemove: () => setState(() => _selectedQual = -1),
      ));
    }
    if (_selectedState != null) {
      chips.add(_activeChip(
        _selectedState!,
        onRemove: () => setState(() => _selectedState = null),
      ));
    }
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        const Icon(Icons.filter_list, color: _C.primaryContainer, size: 18),
        ...chips,
        GestureDetector(
          onTap: () => setState(() { _selectedQual = -1; _selectedState = null; }),
          child: const Text('Clear all',
              style: TextStyle(fontFamily: 'Inter', fontSize: 12,
                  color: _C.error, fontWeight: FontWeight.w600)),
        ),
      ],
    );
  }

  Widget _activeChip(String label, {required VoidCallback onRemove}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: _C.primaryFixed.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: _C.primaryContainer.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: const TextStyle(fontFamily: 'Inter', fontSize: 12,
              fontWeight: FontWeight.w600, color: _C.onPrimaryFixed)),
          const SizedBox(width: 6),
          GestureDetector(
            onTap: onRemove,
            child: const Icon(Icons.close, size: 14, color: _C.primaryContainer),
          ),
        ],
      ),
    );
  }

  // ── Section Title ─────────────────────────────────────────────────────────────
  Widget _buildSectionTitle(String title, {String? trailing, VoidCallback? onTrailing}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title,
            style: const TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 20,
                fontWeight: FontWeight.bold, color: _C.textHi, letterSpacing: -0.3)),
        if (trailing != null)
          GestureDetector(
            onTap: onTrailing,
            child: Text(trailing,
                style: const TextStyle(fontFamily: 'Inter', fontSize: 13,
                    fontWeight: FontWeight.bold, color: _C.primaryContainer)),
          ),
      ],
    );
  }

  // ── 18-Sector Grid ───────────────────────────────────────────────────────────
  Widget _buildSectorGrid() {
    final show = _allSectors.length > 9 ? 9 : _allSectors.length; // first 9 visible
    final sectors = _allSectors;
    return Column(
      children: [
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: show,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.1,
          ),
          itemBuilder: (context, i) => _buildSectorTile(i, sectors[i]),
        ),
        const SizedBox(height: 12),
        // "Show all" expander row
        _TapScale(
          onTap: _showAllSectorsSheet,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 13),
            decoration: BoxDecoration(
              color: _C.surfaceContainerLow,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: _C.outlineVariant.withValues(alpha: 0.4)),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.grid_view, size: 16, color: _C.primaryContainer),
                SizedBox(width: 8),
                Text('Show All 18 Sectors',
                    style: TextStyle(fontFamily: 'Inter', fontSize: 13,
                        fontWeight: FontWeight.bold, color: _C.primaryContainer)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSectorTile(int i, _Sector s) {
    final selected = _selectedSector == i;
    return _TapScale(
      onTap: () {
        HapticFeedback.selectionClick();
        setState(() => _selectedSector = i);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: selected ? s.accent.withValues(alpha: 0.12) : _C.surfaceLowest,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? s.accent.withValues(alpha: 0.4) : _C.outlineVariant.withValues(alpha: 0.3),
            width: selected ? 1.5 : 1,
          ),
          boxShadow: selected
              ? [BoxShadow(color: s.accent.withValues(alpha: 0.15), blurRadius: 10, offset: const Offset(0, 4))]
              : [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 8)],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 36, height: 36,
              decoration: BoxDecoration(
                color: selected ? s.accent.withValues(alpha: 0.15) : _C.surfaceContainerLow,
                shape: BoxShape.circle,
              ),
              child: Icon(s.icon, size: 18, color: selected ? s.accent : _C.textMid),
            ),
            const SizedBox(height: 8),
            Text(
              s.label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 10.5,
                fontWeight: selected ? FontWeight.bold : FontWeight.w500,
                color: selected ? s.accent : _C.textHi,
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Qualification Chips ───────────────────────────────────────────────────────
  Widget _buildQualificationChips() {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: _allQuals.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final q = _allQuals[i];
          final selected = _selectedQual == i;
          return _TapScale(
            onTap: () {
              HapticFeedback.selectionClick();
              setState(() => _selectedQual = selected ? -1 : i);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: selected ? _C.primaryContainer : _C.surfaceLowest,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: selected ? Colors.transparent : _C.outlineVariant,
                ),
                boxShadow: selected
                    ? [BoxShadow(color: _C.primaryContainer.withValues(alpha: 0.3), blurRadius: 8, offset: const Offset(0, 2))]
                    : [],
              ),
              child: Row(
                children: [
                  Icon(q.icon, size: 14,
                      color: selected ? Colors.white : _C.textMid),
                  const SizedBox(width: 6),
                  Text(q.label,
                      style: TextStyle(
                        fontFamily: 'Inter', fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: selected ? Colors.white : _C.textMid,
                      )),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ── State Horizontal Scroll ──────────────────────────────────────────────────
  Widget _buildStateScroll() {
    return SizedBox(
      height: 108,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: _allStates.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, i) {
          final (fullName, abbr, count) = _allStates[i];
          final selected = _selectedState == fullName;
          return _TapScale(
            onTap: () {
              HapticFeedback.selectionClick();
              setState(() => _selectedState = selected ? null : fullName);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 100,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: selected ? _C.primaryFixed.withValues(alpha: 0.6) : _C.surfaceLowest,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: selected ? _C.primaryContainer.withValues(alpha: 0.5) : _C.outlineVariant.withValues(alpha: 0.3),
                  width: selected ? 1.5 : 1,
                ),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 8)],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 36, height: 36,
                    decoration: BoxDecoration(
                      color: selected
                          ? _C.primaryContainer.withValues(alpha: 0.2)
                          : _C.primaryFixed.withValues(alpha: 0.4),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.location_on,
                        color: selected ? _C.primaryContainer : _C.primary, size: 18),
                  ),
                  const SizedBox(height: 6),
                  Text(abbr,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Inter', fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: selected ? _C.primaryContainer : _C.textHi,
                      )),
                  Text('$count Jobs',
                      style: const TextStyle(fontFamily: 'Inter', fontSize: 9.5, color: _C.secondary)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ── Exam Calendar ────────────────────────────────────────────────────────────
  Widget _buildExamCalendar() {
    return Column(
      children: _upcomingExams.map((exam) {
        final urgent = exam.daysLeft <= 30;
        return _TapScale(
          onTap: () => HapticFeedback.lightImpact(),
          child: Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: _C.surfaceLowest,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: urgent
                    ? _C.onErrorContainer.withValues(alpha: 0.2)
                    : _C.outlineVariant.withValues(alpha: 0.3),
              ),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 8)],
            ),
            child: Row(
              children: [
                // Days left badge
                Container(
                  width: 52, height: 52,
                  decoration: BoxDecoration(
                    color: urgent
                        ? _C.errorContainer.withValues(alpha: 0.6)
                        : exam.accent.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('${exam.daysLeft}',
                          style: TextStyle(
                            fontFamily: 'Hanken Grotesk',
                            fontSize: 18, fontWeight: FontWeight.w800,
                            color: urgent ? _C.onErrorContainer : exam.accent,
                          )),
                      Text('days',
                          style: TextStyle(
                            fontFamily: 'Inter', fontSize: 9,
                            fontWeight: FontWeight.w600,
                            color: urgent ? _C.onErrorContainer : exam.accent,
                          )),
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(exam.name,
                          style: const TextStyle(fontFamily: 'Hanken Grotesk',
                              fontSize: 14, fontWeight: FontWeight.bold, color: _C.textHi)),
                      Text(exam.body,
                          style: const TextStyle(fontFamily: 'Inter', fontSize: 11.5, color: _C.textMid)),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.calendar_today, size: 11, color: _C.outline),
                          const SizedBox(width: 4),
                          Text(exam.date,
                              style: const TextStyle(fontFamily: 'Inter', fontSize: 11,
                                  color: _C.outline, fontWeight: FontWeight.w500)),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.notifications_none, color: _C.outline, size: 20),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  // ── Featured Job Card ─────────────────────────────────────────────────────────
  Widget _buildFeaturedCard({
    required String orgAbbr, required String title, required String org,
    required String location, required String salary, required String? urgency,
    required String vacancies, required bool isUrgent, required bool isBookmarked,
  }) {
    return _TapScale(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: _C.surfaceLowest,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: _C.surfaceVariant.withValues(alpha: 0.5)),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 20, offset: const Offset(0, 4))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 48, height: 48,
                  decoration: BoxDecoration(
                    color: _C.surfaceContainer,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: _C.outlineVariant.withValues(alpha: 0.3)),
                  ),
                  child: Center(
                    child: Text(orgAbbr,
                        style: const TextStyle(fontFamily: 'Hanken Grotesk',
                            fontWeight: FontWeight.bold, fontSize: 13, color: _C.primaryContainer)),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title,
                          style: const TextStyle(fontFamily: 'Hanken Grotesk',
                              fontSize: 17, fontWeight: FontWeight.bold, color: _C.textHi, letterSpacing: -0.2)),
                      Text(org,
                          style: const TextStyle(fontFamily: 'Inter', fontSize: 12.5, color: _C.textMid)),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () => HapticFeedback.selectionClick(),
                  child: Icon(
                    isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                    color: isBookmarked ? _C.primaryContainer : _C.outline, size: 22,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8, runSpacing: 8,
              children: [
                _buildMiniTag(Icons.location_on, location, _C.surfaceContainerLow, _C.secondary),
                _buildMiniTag(Icons.payments_outlined, salary, _C.surfaceContainerLow, _C.secondary),
                if (urgency != null)
                  _buildMiniTag(Icons.timer_outlined, urgency,
                      isUrgent ? _C.errorContainer.withValues(alpha: 0.5) : _C.surfaceContainerLow,
                      isUrgent ? _C.onErrorContainer : _C.secondary),
              ],
            ),
            Container(margin: const EdgeInsets.symmetric(vertical: 14), height: 1, color: _C.surfaceVariant),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                RichText(
                  text: TextSpan(
                    style: const TextStyle(fontFamily: 'Inter', fontSize: 12.5, color: _C.textMid),
                    children: [
                      const TextSpan(text: 'Vacancies: '),
                      TextSpan(text: vacancies,
                          style: const TextStyle(fontWeight: FontWeight.bold, color: _C.textHi)),
                    ],
                  ),
                ),
                _PrimaryBtn(label: 'Apply Now', onTap: () {}),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMiniTag(IconData icon, String text, Color bg, Color fg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(8)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: fg),
          const SizedBox(width: 4),
          Text(text, style: TextStyle(fontFamily: 'Inter', fontSize: 11.5,
              fontWeight: FontWeight.w600, color: fg)),
        ],
      ),
    );
  }

  // ── Bento ─────────────────────────────────────────────────────────────────────
  Widget _buildBentoSection() {
    return Column(
      children: [
        _TapScale(
          onTap: () {},
          child: Container(
            width: double.infinity, padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [_C.primaryContainer, _C.primary],
                begin: Alignment.topLeft, end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Stack(
              children: [
                Positioned(right: -20, top: -20,
                    child: Icon(Icons.school, size: 120,
                        color: _C.onPrimary.withValues(alpha: 0.08))),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Prepare for Success',
                        style: TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 21,
                            fontWeight: FontWeight.bold, color: _C.onPrimary)),
                    const SizedBox(height: 6),
                    Text('Previous year papers, mock tests, and expert guidance.',
                        style: TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 13,
                            color: _C.primaryFixedDim, height: 1.4)),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                      decoration: BoxDecoration(color: _C.surfaceLowest,
                          borderRadius: BorderRadius.circular(999),
                          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 8)]),
                      child: const Text('Start Prep',
                          style: TextStyle(fontFamily: 'Inter', fontSize: 13,
                              fontWeight: FontWeight.bold, color: _C.primaryContainer)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            // Job Alerts
            Expanded(
              child: _TapScale(
                onTap: () {},
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: _C.surfaceLowest,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: _C.outlineVariant.withValues(alpha: 0.3)),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 8)],
                  ),
                  child: Column(
                    children: [
                      Container(width: 44, height: 44,
                          decoration: BoxDecoration(color: _C.secondaryFixed, borderRadius: BorderRadius.circular(12)),
                          child: const Icon(Icons.notifications_active, color: _C.onSecondaryFixed, size: 22)),
                      const SizedBox(height: 10),
                      const Text('Job Alerts',
                          style: TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 15,
                              fontWeight: FontWeight.bold, color: _C.textHi)),
                      const Text('Never miss updates',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontFamily: 'Inter', fontSize: 11, color: _C.textMid)),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            // Exam Calendar shortcut
            Expanded(
              child: _TapScale(
                onTap: () {},
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: _C.surfaceLowest,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: _C.outlineVariant.withValues(alpha: 0.3)),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 8)],
                  ),
                  child: Column(
                    children: [
                      Container(width: 44, height: 44,
                          decoration: BoxDecoration(
                              color: _C.amberContainer, borderRadius: BorderRadius.circular(12)),
                          child: const Icon(Icons.event_note, color: _C.onAmber, size: 22)),
                      const SizedBox(height: 10),
                      const Text('Exam Dates',
                          style: TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 15,
                              fontWeight: FontWeight.bold, color: _C.textHi)),
                      const Text('Full calendar view',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontFamily: 'Inter', fontSize: 11, color: _C.textMid)),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ── Profile Completion CTA ────────────────────────────────────────────────────
  Widget _buildProfileCta() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _C.surfaceLowest,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _C.primaryContainer.withValues(alpha: 0.2)),
        boxShadow: [BoxShadow(color: _C.primaryContainer.withValues(alpha: 0.06), blurRadius: 16)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44, height: 44,
                decoration: BoxDecoration(
                    color: _C.primaryFixed.withValues(alpha: 0.5), shape: BoxShape.circle),
                child: const Icon(Icons.person_pin, color: _C.primaryContainer, size: 22),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Complete Your Profile',
                        style: TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 16,
                            fontWeight: FontWeight.bold, color: _C.textHi)),
                    Text('Get personalized job matches',
                        style: TextStyle(fontFamily: 'Inter', fontSize: 12, color: _C.textMid)),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16, color: _C.outline),
            ],
          ),
          const SizedBox(height: 16),
          // Progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: 0.6,
              minHeight: 8,
              backgroundColor: _C.surfaceContainerHigh,
              valueColor: const AlwaysStoppedAnimation<Color>(_C.primaryContainer),
            ),
          ),
          const SizedBox(height: 8),
          const Text('60% complete — Add your state and qualification to unlock more',
              style: TextStyle(fontFamily: 'Inter', fontSize: 11.5, color: _C.textMid)),
        ],
      ),
    );
  }

  // ── Bottom Sheets ─────────────────────────────────────────────────────────────
  void _showAdvancedFilterSheet() {
    HapticFeedback.mediumImpact();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _FilterBottomSheet(
        selectedQual: _selectedQual,
        selectedState: _selectedState,
        onApply: (qual, state) => setState(() {
          _selectedQual = qual;
          _selectedState = state;
        }),
      ),
    );
  }

  void _showStateSheet() {
    HapticFeedback.mediumImpact();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _StatePickerSheet(
        selected: _selectedState,
        onPick: (s) => setState(() => _selectedState = s),
      ),
    );
  }

  void _showAllSectorsSheet() {
    HapticFeedback.mediumImpact();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _SectorPickerSheet(
        selectedIndex: _selectedSector,
        onPick: (i) => setState(() => _selectedSector = i),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════════════════════════
// Filter Bottom Sheet  (Qualification + State + Quick Filters)
// ════════════════════════════════════════════════════════════════════════════════
class _FilterBottomSheet extends StatefulWidget {
  final int selectedQual;
  final String? selectedState;
  final void Function(int qual, String? state) onApply;
  const _FilterBottomSheet({required this.selectedQual, required this.selectedState, required this.onApply});
  @override
  State<_FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<_FilterBottomSheet> {
  late int _qual;
  late String? _state;

  final _quickFilters = [
    'New Today', 'Closing Soon', 'High Vacancies', 'No Exam', 'Work from Home',
  ];
  final Set<String> _quickSelected = {};

  @override
  void initState() {
    super.initState();
    _qual = widget.selectedQual;
    _state = widget.selectedState;
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (_, ctrl) => Container(
        decoration: const BoxDecoration(
          color: _C.surfaceLowest,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: Column(
          children: [
            // Handle
            Container(margin: const EdgeInsets.symmetric(vertical: 12),
                width: 40, height: 4,
                decoration: BoxDecoration(color: _C.outlineVariant, borderRadius: BorderRadius.circular(999))),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Filters', style: TextStyle(fontFamily: 'Hanken Grotesk',
                      fontSize: 22, fontWeight: FontWeight.bold, color: _C.textHi)),
                  GestureDetector(
                    onTap: () => setState(() { _qual = -1; _state = null; _quickSelected.clear(); }),
                    child: const Text('Reset', style: TextStyle(fontFamily: 'Inter',
                        fontSize: 13, color: _C.error, fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView(
                controller: ctrl,
                padding: const EdgeInsets.symmetric(horizontal: 24),
                children: [
                  const SizedBox(height: 16),
                  // ── Qualification ──
                  const Text('Qualification', style: TextStyle(fontFamily: 'Hanken Grotesk',
                      fontSize: 16, fontWeight: FontWeight.bold, color: _C.textHi)),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8, runSpacing: 10,
                    children: _allQuals.asMap().entries.map((e) {
                      final sel = _qual == e.key;
                      return GestureDetector(
                        onTap: () => setState(() => _qual = sel ? -1 : e.key),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: sel ? _C.primaryContainer : _C.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(color: sel ? Colors.transparent : _C.outlineVariant),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(e.value.icon, size: 13,
                                  color: sel ? Colors.white : _C.textMid),
                              const SizedBox(width: 6),
                              Text(e.value.label,
                                  style: TextStyle(fontFamily: 'Inter', fontSize: 12.5,
                                      fontWeight: FontWeight.w600,
                                      color: sel ? Colors.white : _C.textMid)),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 28),
                  // ── State ──
                  const Text('State / UT', style: TextStyle(fontFamily: 'Hanken Grotesk',
                      fontSize: 16, fontWeight: FontWeight.bold, color: _C.textHi)),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8, runSpacing: 10,
                    children: _allStates.map((s) {
                      final sel = _state == s.$1;
                      return GestureDetector(
                        onTap: () => setState(() => _state = sel ? null : s.$1),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: sel ? _C.primaryFixed.withValues(alpha: 0.7) : _C.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(color: sel
                                ? _C.primaryContainer.withValues(alpha: 0.5)
                                : _C.outlineVariant),
                          ),
                          child: Text(s.$2,
                              style: TextStyle(fontFamily: 'Inter', fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: sel ? _C.primaryContainer : _C.textMid)),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 28),
                  // ── Quick Filters ──
                  const Text('Quick Filters', style: TextStyle(fontFamily: 'Hanken Grotesk',
                      fontSize: 16, fontWeight: FontWeight.bold, color: _C.textHi)),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8, runSpacing: 10,
                    children: _quickFilters.map((f) {
                      final sel = _quickSelected.contains(f);
                      return GestureDetector(
                        onTap: () => setState(() => sel ? _quickSelected.remove(f) : _quickSelected.add(f)),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: sel ? const Color(0xFF004E32).withValues(alpha: 0.12) : _C.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(color: sel
                                ? const Color(0xFF004E32).withValues(alpha: 0.4)
                                : _C.outlineVariant),
                          ),
                          child: Text(f,
                              style: TextStyle(fontFamily: 'Inter', fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: sel ? const Color(0xFF004E32) : _C.textMid)),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
            // Apply button
            Container(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
              child: SafeArea(
                child: SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () { widget.onApply(_qual, _state); Navigator.pop(context); },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _C.primaryContainer,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    child: const Text('Apply Filters',
                        style: TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 16,
                            fontWeight: FontWeight.bold)),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ════════════════════════════════════════════════════════════════════════════════
// State Picker Sheet
// ════════════════════════════════════════════════════════════════════════════════
class _StatePickerSheet extends StatefulWidget {
  final String? selected;
  final void Function(String?) onPick;
  const _StatePickerSheet({required this.selected, required this.onPick});
  @override
  State<_StatePickerSheet> createState() => _StatePickerSheetState();
}

class _StatePickerSheetState extends State<_StatePickerSheet> {
  String? _picked;
  String _search = '';

  @override
  void initState() {
    super.initState();
    _picked = widget.selected;
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _allStates.where((s) =>
        s.$1.toLowerCase().contains(_search.toLowerCase())).toList();

    return DraggableScrollableSheet(
      initialChildSize: 0.75,
      maxChildSize: 0.92,
      builder: (_, ctrl) => Container(
        decoration: const BoxDecoration(
          color: _C.surfaceLowest,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: Column(
          children: [
            Container(margin: const EdgeInsets.symmetric(vertical: 12),
                width: 40, height: 4,
                decoration: BoxDecoration(color: _C.outlineVariant, borderRadius: BorderRadius.circular(999))),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Select State / UT',
                      style: TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 22,
                          fontWeight: FontWeight.bold, color: _C.textHi)),
                  const SizedBox(height: 12),
                  TextField(
                    onChanged: (v) => setState(() => _search = v),
                    decoration: InputDecoration(
                      hintText: 'Search state...',
                      prefixIcon: const Icon(Icons.search, color: _C.outline),
                      filled: true, fillColor: _C.surfaceContainerLow,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
                      contentPadding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                controller: ctrl,
                itemCount: filtered.length,
                itemBuilder: (_, i) {
                  final (fullName, abbr, count) = filtered[i];
                  final sel = _picked == fullName;
                  return ListTile(
                    onTap: () {
                      setState(() => _picked = sel ? null : fullName);
                      widget.onPick(sel ? null : fullName);
                      Navigator.pop(context);
                    },
                    leading: Container(
                      width: 40, height: 40,
                      decoration: BoxDecoration(
                        color: sel ? _C.primaryFixed : _C.surfaceContainerLow,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.location_on,
                          color: sel ? _C.primaryContainer : _C.outline, size: 18),
                    ),
                    title: Text(fullName,
                        style: TextStyle(fontFamily: 'Inter', fontSize: 14,
                            fontWeight: sel ? FontWeight.bold : FontWeight.w500,
                            color: sel ? _C.primaryContainer : _C.textHi)),
                    trailing: Text(count,
                        style: const TextStyle(fontFamily: 'Inter', fontSize: 12, color: _C.textMid)),
                    selected: sel,
                    selectedTileColor: _C.primaryFixed.withValues(alpha: 0.3),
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

// ════════════════════════════════════════════════════════════════════════════════
// All-Sectors Picker Sheet
// ════════════════════════════════════════════════════════════════════════════════
class _SectorPickerSheet extends StatelessWidget {
  final int selectedIndex;
  final void Function(int) onPick;
  const _SectorPickerSheet({required this.selectedIndex, required this.onPick});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      maxChildSize: 0.92,
      builder: (_, ctrl) => Container(
        decoration: const BoxDecoration(
          color: _C.surfaceLowest,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: Column(
          children: [
            Container(margin: const EdgeInsets.symmetric(vertical: 12),
                width: 40, height: 4,
                decoration: BoxDecoration(color: _C.outlineVariant, borderRadius: BorderRadius.circular(999))),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  Text('All Sectors',
                      style: TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 22,
                          fontWeight: FontWeight.bold, color: _C.textHi)),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: GridView.builder(
                controller: ctrl,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 1.0,
                ),
                itemCount: _allSectors.length,
                itemBuilder: (_, i) {
                  final s = _allSectors[i];
                  final sel = selectedIndex == i;
                  return GestureDetector(
                    onTap: () { onPick(i); Navigator.pop(context); },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      decoration: BoxDecoration(
                        color: sel ? s.accent.withValues(alpha: 0.12) : _C.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: sel ? s.accent.withValues(alpha: 0.4) : _C.outlineVariant.withValues(alpha: 0.3),
                          width: sel ? 1.5 : 1,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(s.icon, size: 22, color: sel ? s.accent : _C.textMid),
                          const SizedBox(height: 8),
                          Text(s.label, textAlign: TextAlign.center, maxLines: 2,
                              style: TextStyle(fontFamily: 'Inter', fontSize: 10,
                                  fontWeight: sel ? FontWeight.bold : FontWeight.w500,
                                  color: sel ? s.accent : _C.textHi, height: 1.2)),
                        ],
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

// ════════════════════════════════════════════════════════════════════════════════
// Helpers
// ════════════════════════════════════════════════════════════════════════════════
class _TapScale extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;
  const _TapScale({required this.child, required this.onTap});
  @override
  State<_TapScale> createState() => _TapScaleState();
}

class _TapScaleState extends State<_TapScale> with SingleTickerProviderStateMixin {
  late AnimationController _c;
  late Animation<double> _s;
  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 90));
    _s = Tween(begin: 1.0, end: 0.97).animate(CurvedAnimation(parent: _c, curve: Curves.easeInOut));
  }
  @override
  void dispose() { _c.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTapDown: (_) { HapticFeedback.lightImpact(); _c.forward(); },
    onTapUp: (_) { _c.reverse(); widget.onTap(); },
    onTapCancel: () => _c.reverse(),
    child: ScaleTransition(scale: _s, child: widget.child),
  );
}

class _PrimaryBtn extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _PrimaryBtn({required this.label, required this.onTap});
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: _C.primaryContainer,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: _C.primaryContainer.withValues(alpha: 0.25), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Text(label,
          style: const TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.bold,
              fontSize: 13, color: Colors.white)),
    ),
  );
}
