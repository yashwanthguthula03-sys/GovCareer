import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:careeros_mobile/domain/models/job_entity.dart';
import 'package:careeros_mobile/core/utils/date_formatter.dart';

// ─── Design tokens (Stitch) ────────────────────────────────────────────────
abstract final class _C {
  static const Color bg                    = Color(0xFFF8F9FB);
  static const Color surfaceLowest         = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow   = Color(0xFFF3F4F6);
  static const Color surfaceContainer      = Color(0xFFEDEEF0);
  static const Color surfaceContainerHigh  = Color(0xFFE7E8EA);
  static const Color surfaceVariant        = Color(0xFFE1E2E4);
  static const Color outlineVariant        = Color(0xFFC3C6D6);
  static const Color outline               = Color(0xFF737685);
  static const Color primary               = Color(0xFF003D9B);
  static const Color primaryContainer      = Color(0xFF0052CC);
  static const Color primaryFixed          = Color(0xFFDAE2FF);
  static const Color onPrimary             = Color(0xFFFFFFFF);
  static const Color secondaryContainer    = Color(0xFFCDDDFF);
  static const Color onSecondaryContainer  = Color(0xFF51617E);
  static const Color textHi                = Color(0xFF191C1E);
  static const Color textMid               = Color(0xFF434654);
  static const Color error                 = Color(0xFFBA1A1A);
  static const Color errorContainer        = Color(0xFFFFDAD6);
  static const Color onErrorContainer      = Color(0xFF93000A);
}

class JobDetailScreen extends StatefulWidget {
  final JobEntity job;
  const JobDetailScreen({super.key, required this.job});

  @override
  State<JobDetailScreen> createState() => _JobDetailScreenState();
}

class _JobDetailScreenState extends State<JobDetailScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _anim;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  bool _isBookmarked = false;

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    _fadeAnim = CurvedAnimation(parent: _anim, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(begin: const Offset(0, 0.05), end: Offset.zero)
        .animate(CurvedAnimation(parent: _anim, curve: Curves.easeOut));
    _anim.forward();
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final job = widget.job;
    final companyName = job.recruitingBody?.name ?? 'Government of India';
    final location = job.eligibility.isNotEmpty ? 'All India' : 'Various Locations';
    final payLevel = 'Refer Notification';
    final deadline = formatDeadlineDistance(job.updatedDate.toIso8601String());

    return Scaffold(
      backgroundColor: _C.bg,
      body: SlideTransition(
        position: _slideAnim,
        child: FadeTransition(
          opacity: _fadeAnim,
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              _buildAppBar(context),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      const SizedBox(height: 16),
                      _buildHero(job.title, companyName, location, payLevel),
                      const SizedBox(height: 20),
                      _buildDisclaimer(companyName),
                      const SizedBox(height: 20),
                      _buildBentoGrid(deadline),
                      const SizedBox(height: 20),
                      _buildEligibilityCard(job),
                      const SizedBox(height: 20),
                      _buildVacancyCard(),
                      const SizedBox(height: 20),
                      _buildSyllabusCard(),
                      const SizedBox(height: 20),
                      _buildHowToApplyCard(),
                      const SizedBox(height: 120),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildStickyApplyBar(),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return SliverAppBar(
      backgroundColor: _C.bg,
      elevation: 0,
      pinned: true,
      scrolledUnderElevation: 1,
      surfaceTintColor: _C.bg,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: _C.textHi),
        onPressed: () => context.pop(),
      ),
      centerTitle: true,
      title: const Text(
        'GovJob Career',
        style: TextStyle(
          fontFamily: 'Hanken Grotesk',
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: _C.primary,
        ),
      ),
      actions: [
        IconButton(
          icon: Icon(
            _isBookmarked ? Icons.bookmark : Icons.bookmark_border,
            color: _isBookmarked ? _C.primary : _C.textMid,
          ),
          onPressed: () {
            HapticFeedback.selectionClick();
            setState(() => _isBookmarked = !_isBookmarked);
          },
        ),
      ],
    );
  }

  Widget _buildHero(String title, String org, String location, String pay) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.9),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
            boxShadow: [
              BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 20, offset: const Offset(0, 4))
            ],
          ),
          child: Stack(
            children: [
              Positioned(
                right: -8,
                top: -8,
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: _C.primaryContainer.withValues(alpha: 0.08),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Column(
                children: [
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      color: _C.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(Icons.account_balance, size: 36, color: _C.primary),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: 'Hanken Grotesk',
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: _C.textHi,
                      letterSpacing: -0.5,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    org,
                    style: const TextStyle(
                      fontFamily: 'Hanken Grotesk',
                      fontSize: 16,
                      color: _C.textMid,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    alignment: WrapAlignment.center,
                    children: [
                      _buildPill(Icons.work_outline, 'Full-Time', _C.primaryFixed.withValues(alpha: 0.5), _C.primary),
                      _buildPill(Icons.location_on_outlined, location, _C.surfaceContainerHigh, _C.textHi),
                      _buildPill(Icons.payments_outlined, pay, _C.surfaceContainerHigh, _C.textHi),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: _C.surfaceLowest,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: _C.outlineVariant),
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8)],
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.picture_as_pdf, color: _C.error, size: 16),
                        SizedBox(width: 8),
                        Text(
                          'Official Notification PDF',
                          style: TextStyle(fontFamily: 'Inter', fontSize: 13, fontWeight: FontWeight.w600, color: _C.textHi),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPill(IconData icon, String text, Color bg, Color fgColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(999)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: fgColor),
          const SizedBox(width: 4),
          Text(text, style: TextStyle(fontFamily: 'Inter', fontSize: 12, fontWeight: FontWeight.w600, color: fgColor)),
        ],
      ),
    );
  }

  Widget _buildDisclaimer(String org) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _C.primaryFixed.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(16),
        border: const Border(left: BorderSide(color: _C.primaryContainer, width: 4)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline, color: _C.primaryContainer, size: 18),
          const SizedBox(width: 12),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 13, color: _C.textMid, height: 1.5),
                children: [
                  const TextSpan(
                    text: 'Official Source: ',
                    style: TextStyle(fontWeight: FontWeight.bold, color: _C.textHi),
                  ),
                  TextSpan(
                    text: 'Information provided here is based on the $org official notification. Please verify all details on the official website before applying.',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBentoGrid(String deadline) {
    return Row(
      children: [
        Expanded(
          child: _buildInfoCard(
            icon: Icons.calendar_month_outlined,
            iconBg: _C.secondaryContainer,
            iconColor: _C.onSecondaryContainer,
            title: 'Important Dates',
            rows: [
              ('Start Date', '15 Oct 2023', false),
              ('Last Date', deadline, true),
              ('Exam Date', 'Jan 2024', false),
            ],
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildInfoCard(
            icon: Icons.currency_rupee_outlined,
            iconBg: _C.secondaryContainer,
            iconColor: _C.onSecondaryContainer,
            title: 'Application Fee',
            rows: [
              ('General / OBC', '₹500', false),
              ('SC / ST / PwBD', 'Exempted', false),
              ('Women', 'Exempted', false),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String title,
    required List<(String, String, bool)> rows,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _C.outlineVariant.withValues(alpha: 0.3)),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 16, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
                child: Icon(icon, size: 16, color: iconColor),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Hanken Grotesk',
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: _C.textHi,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...rows.asMap().entries.map((e) {
            final (label, value, isError) = e.value;
            final isLast = e.key == rows.length - 1;
            return Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        label,
                        style: const TextStyle(fontFamily: 'Inter', fontSize: 11, color: _C.textMid),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      value,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: isError ? _C.error : _C.textHi,
                      ),
                    ),
                  ],
                ),
                if (!isLast) ...[
                  const SizedBox(height: 8),
                  Container(height: 0.5, color: _C.surfaceVariant),
                  const SizedBox(height: 8),
                ],
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildEligibilityCard(JobEntity job) {
    return _buildSection(
      icon: Icons.fact_check_outlined,
      title: 'Eligibility Criteria',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSubSection('Age Limit (as on 01.08.2023)', [
            'Minimum Age: 18 Years',
            'Maximum Age: 27 Years',
            'Age relaxation applicable as per government rules.',
          ]),
          const SizedBox(height: 20),
          Container(height: 1, color: _C.surfaceVariant),
          const SizedBox(height: 20),
          const Text(
            'Educational Qualification',
            style: TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 16, fontWeight: FontWeight.bold, color: _C.textHi),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _C.surfaceContainerLow,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              job.eligibility.isNotEmpty && job.eligibility.first.requiredDegreeType != null
                  ? 'Required: ${job.eligibility.first.requiredDegreeType}'
                  : 'Graduate Degree in any discipline from a recognized University with proficiency in use of computers. Knowledge of MS Office and basic accounting software preferred.',
              style: const TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 14, color: _C.textMid, height: 1.6),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVacancyCard() {
    return _buildSection(
      icon: Icons.format_list_numbered_outlined,
      title: 'Vacancy Details',
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Table(
          border: TableBorder.all(color: _C.surfaceVariant, borderRadius: BorderRadius.circular(12)),
          columnWidths: const {0: FlexColumnWidth(2), 1: FlexColumnWidth(1.5), 2: FlexColumnWidth(1)},
          children: [
            _buildTableHeader(['Post Name', 'Zone', 'Total']),
            _buildTableRow(['AG-III (General)', 'North', '463'], false),
            _buildTableRow(['AG-III (Accounts)', 'North', '142'], true),
            _buildTableRow(['AG-III (Technical)', 'North', '611'], false),
          ],
        ),
      ),
    );
  }

  TableRow _buildTableHeader(List<String> cols) {
    return TableRow(
      decoration: const BoxDecoration(color: _C.surfaceContainerLow),
      children: cols.map((c) => Padding(
        padding: const EdgeInsets.all(12),
        child: Text(c, style: const TextStyle(fontFamily: 'Inter', fontSize: 12, fontWeight: FontWeight.w600, color: _C.textMid)),
      )).toList(),
    );
  }

  TableRow _buildTableRow(List<String> cols, bool alt) {
    return TableRow(
      decoration: BoxDecoration(color: alt ? _C.bg : _C.surfaceLowest),
      children: cols.asMap().entries.map((e) => Padding(
        padding: const EdgeInsets.all(12),
        child: Text(
          e.value,
          style: TextStyle(
            fontFamily: 'Hanken Grotesk',
            fontSize: 13,
            color: _C.textHi,
            fontWeight: e.key == cols.length - 1 ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      )).toList(),
    );
  }

  Widget _buildSyllabusCard() {
    return _buildSection(
      icon: Icons.menu_book_outlined,
      title: 'Exam Syllabus',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'The selection process consists of an online examination followed by a document verification.',
            style: TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 14, color: _C.textMid, height: 1.6),
          ),
          const SizedBox(height: 16),
          const Text('Phase-I Examination',
              style: TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 16, fontWeight: FontWeight.bold, color: _C.textHi)),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Table(
              border: TableBorder.all(color: _C.surfaceVariant, borderRadius: BorderRadius.circular(12)),
              children: [
                _buildTableHeader(['Subject', 'Questions', 'Duration']),
                _buildTableRow(['English Language', '30', '20 mins'], false),
                _buildTableRow(['Reasoning Ability', '35', '20 mins'], true),
                _buildTableRow(['Numerical Aptitude', '35', '20 mins'], false),
                _buildTableRow(['Total', '100', '60 mins'], true),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHowToApplyCard() {
    final steps = [
      ('Registration', "Visit the official portal and click on 'New Registration'."),
      ('Fill Application', 'Enter personal, educational, and contact details accurately.'),
      ('Upload Documents', 'Upload scanned copies of your photograph, signature, and required certificates.'),
      ('Fee Payment', 'Pay the application fee through the online payment gateway.'),
      ('Final Submission', 'Review your application and submit. Download the confirmation page for future reference.'),
    ];

    return _buildSection(
      icon: Icons.how_to_reg_outlined,
      title: 'How to Apply',
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _C.surfaceContainerLow,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: _C.surfaceVariant),
            ),
            child: const Row(
              children: [
                Icon(Icons.ads_click, color: _C.primaryContainer, size: 18),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Follow these steps on the official government portal.',
                    style: TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 13, color: _C.textMid),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          ...steps.asMap().entries.map((e) => Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: _C.primaryFixed.withValues(alpha: 0.5),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '${e.key + 1}',
                      style: const TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.bold, fontSize: 13, color: _C.primaryContainer),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        e.value.$1,
                        style: const TextStyle(fontFamily: 'Hanken Grotesk', fontWeight: FontWeight.bold, fontSize: 15, color: _C.textHi),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        e.value.$2,
                        style: const TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 13, color: _C.textMid, height: 1.4),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildSection({required IconData icon, required String title, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _C.outlineVariant.withValues(alpha: 0.3)),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 16, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: _C.primaryContainer, size: 22),
              const SizedBox(width: 10),
              Text(
                title,
                style: const TextStyle(
                  fontFamily: 'Hanken Grotesk',
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: _C.textHi,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          child,
        ],
      ),
    );
  }

  Widget _buildSubSection(String title, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 16, fontWeight: FontWeight.bold, color: _C.textHi)),
        const SizedBox(height: 8),
        ...items.map((item) => Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('• ', style: TextStyle(color: _C.textMid, fontSize: 14)),
              Expanded(child: Text(item, style: const TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 14, color: _C.textMid, height: 1.5))),
            ],
          ),
        )),
      ],
    );
  }

  Widget _buildStickyApplyBar() {
    return Container(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 16,
        bottom: 16 + MediaQuery.of(context).padding.bottom,
      ),
      decoration: BoxDecoration(
        color: _C.surfaceLowest.withValues(alpha: 0.95),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 20, offset: const Offset(0, -4))],
      ),
      child: Row(
        children: [
          // Share button
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              border: Border.all(color: _C.outlineVariant, width: 1.5),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.share_outlined, color: _C.textMid),
          ),
          const SizedBox(width: 16),
          // Apply button
          Expanded(
            child: GestureDetector(
              onTap: () { HapticFeedback.mediumImpact(); },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                height: 52,
                decoration: BoxDecoration(
                  color: _C.primaryContainer,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: _C.primaryContainer.withValues(alpha: 0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    )
                  ],
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Apply on Official Portal',
                      style: TextStyle(
                        fontFamily: 'Hanken Grotesk',
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.open_in_new, color: Colors.white, size: 18),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
