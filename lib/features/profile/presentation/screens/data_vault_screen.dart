import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Design tokens (match dashboard)
// ─────────────────────────────────────────────────────────────────────────────
abstract final class _C {
  static const bg               = Color(0xFFF8F9FB);
  static const surface          = Color(0xFFFFFFFF);
  static const surfaceLow       = Color(0xFFF3F4F6);
  static const outline          = Color(0xFF737685);
  static const outlineVariant   = Color(0xFFC3C6D6);
  static const textHi           = Color(0xFF191C1E);
  static const textMid          = Color(0xFF434654);
  static const primary          = Color(0xFF003D9B);
  static const primaryContainer = Color(0xFF0052CC);
  static const primaryFixed     = Color(0xFFDAE2FF);
  static const error            = Color(0xFFBA1A1A);
  static const errorContainer   = Color(0xFFFFDAD6);
  static const onErrorContainer = Color(0xFF93000A);
  static const amberContainer   = Color(0xFFFEF3C7);
  static const onAmber          = Color(0xFF78350F);
  static const green            = Color(0xFF1B5E20);
  static const greenContainer   = Color(0xFFE8F5E9);
}

// ─────────────────────────────────────────────────────────────────────────────
// DataVaultScreen
// ─────────────────────────────────────────────────────────────────────────────
class DataVaultScreen extends StatefulWidget {
  const DataVaultScreen({super.key});

  @override
  State<DataVaultScreen> createState() => _DataVaultScreenState();
}

class _DataVaultScreenState extends State<DataVaultScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _fadeCtrl;
  late Animation<double> _fadeAnim;

  bool _isExporting  = false;
  bool _isDeleting   = false;

  @override
  void initState() {
    super.initState();
    _fadeCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOut);
    _fadeCtrl.forward();
  }

  @override
  void dispose() {
    _fadeCtrl.dispose();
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

  // ── App Bar ─────────────────────────────────────────────────────────────────
  Widget _buildAppBar() {
    return SliverAppBar(
      backgroundColor: _C.bg,
      pinned: true,
      elevation: 0,
      scrolledUnderElevation: 1,
      surfaceTintColor: _C.bg,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new, size: 20, color: _C.textHi),
        onPressed: () => Navigator.of(context).pop(),
      ),
      title: const Text(
        'Data & Privacy',
        style: TextStyle(
          fontFamily: 'Hanken Grotesk',
          fontSize: 20, fontWeight: FontWeight.w700,
          color: _C.textHi, letterSpacing: -0.3,
        ),
      ),
    );
  }

  // ── Body ────────────────────────────────────────────────────────────────────
  Widget _buildBody() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          _buildTrustBadge(),
          const SizedBox(height: 28),
          _buildSectionHeader('Your Data', Icons.storage_outlined),
          const SizedBox(height: 12),
          _buildExportCard(),
          const SizedBox(height: 28),
          _buildSectionHeader('Privacy Controls', Icons.shield_outlined),
          const SizedBox(height: 12),
          _buildControlCard(
            title: 'Delete Eligibility Profile',
            subtitle: 'Removes your date of birth, category, qualification, and state. Your job history and career graph are preserved.',
            icon: Icons.person_remove_outlined,
            iconColor: _C.onAmber,
            iconBg: _C.amberContainer,
            buttonLabel: 'Delete Profile Data',
            buttonColor: _C.onAmber,
            onTap: () => _confirmDelete(
              title: 'Delete Eligibility Profile?',
              description: 'This will remove your date of birth, category, qualification, and state. Your career history and bookmarks will be preserved.\n\nYou can re-enter this information at any time.',
              action: 'delete_eligibility',
              buttonLabel: 'Delete Profile',
            ),
          ),
          const SizedBox(height: 12),
          _buildControlCard(
            title: 'Delete Career Intelligence',
            subtitle: 'Resets your Career Graph — sector interest scores, preparation streams, and exam history. Your tracked jobs are preserved.',
            icon: Icons.psychology_outlined,
            iconColor: _C.outline,
            iconBg: _C.surfaceLow,
            buttonLabel: 'Reset Career Graph',
            buttonColor: _C.textMid,
            onTap: () => _confirmDelete(
              title: 'Reset Career Intelligence?',
              description: 'This will clear your sector interest scores, preparation streams, and exam history. Your career event log and tracked jobs will be preserved.',
              action: 'delete_career_graph',
              buttonLabel: 'Reset',
            ),
          ),
          const SizedBox(height: 12),
          _buildControlCard(
            title: 'Delete Career History',
            subtitle: 'Permanently removes all career events — applications, exam records, and status updates. This cannot be undone.',
            icon: Icons.history_toggle_off_outlined,
            iconColor: _C.onErrorContainer,
            iconBg: _C.errorContainer.withValues(alpha: 0.5),
            buttonLabel: 'Delete History',
            buttonColor: _C.error,
            onTap: () => _confirmDelete(
              title: 'Delete Career History?',
              description: 'This will permanently remove all career events — applications, exam records, and status updates.\n\nThis action CANNOT be undone.',
              action: 'delete_career_history',
              buttonLabel: 'Permanently Delete',
              isDestructive: true,
            ),
          ),
          const SizedBox(height: 28),
          _buildSectionHeader('Account', Icons.manage_accounts_outlined),
          const SizedBox(height: 12),
          _buildDeleteAccountCard(),
          const SizedBox(height: 28),
          _buildLegalLinks(),
          const SizedBox(height: 100),
        ],
      ),
    );
  }

  // ── Trust Badge ──────────────────────────────────────────────────────────────
  Widget _buildTrustBadge() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _C.primaryFixed.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _C.primaryContainer.withValues(alpha: 0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: _C.primaryContainer.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.verified_user, color: _C.primaryContainer, size: 20),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Your data stays with you',
                    style: TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 15,
                        fontWeight: FontWeight.w700, color: _C.primary)),
                SizedBox(height: 4),
                Text(
                  'GovCareer processes your eligibility profile locally on your device. '
                  'We never sell your data or share it with third parties. '
                  'You can export or delete it at any time.',
                  style: TextStyle(fontFamily: 'Inter', fontSize: 12.5,
                      color: _C.textMid, height: 1.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Section Header ───────────────────────────────────────────────────────────
  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 18, color: _C.textMid),
        const SizedBox(width: 8),
        Text(title,
            style: const TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 18,
                fontWeight: FontWeight.bold, color: _C.textHi, letterSpacing: -0.2)),
      ],
    );
  }

  // ── Export Card ──────────────────────────────────────────────────────────────
  Widget _buildExportCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _C.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _C.outlineVariant.withValues(alpha: 0.3)),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 12, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: _C.greenContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.download_outlined, color: _C.green, size: 22),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Download My Data',
                        style: TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 16,
                            fontWeight: FontWeight.w700, color: _C.textHi)),
                    SizedBox(height: 2),
                    Text('Export your profile, career history, and graph',
                        style: TextStyle(fontFamily: 'Inter', fontSize: 12.5, color: _C.textMid)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'You will receive a JSON file containing:\n'
            '• Your eligibility profile\n'
            '• Complete career event history\n'
            '• Career Graph data & sector scores\n'
            '• All tracked jobs',
            style: TextStyle(fontFamily: 'Inter', fontSize: 12.5, color: _C.textMid, height: 1.6),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _isExporting ? null : _exportData,
              icon: _isExporting
                  ? const SizedBox(width: 16, height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                  : const Icon(Icons.download, size: 18),
              label: Text(_isExporting ? 'Exporting…' : 'Export All Data'),
              style: FilledButton.styleFrom(
                backgroundColor: _C.green,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                textStyle: const TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.w600, fontSize: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Control Card ─────────────────────────────────────────────────────────────
  Widget _buildControlCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
    required Color iconBg,
    required String buttonLabel,
    required Color buttonColor,
    required VoidCallback onTap,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _C.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _C.outlineVariant.withValues(alpha: 0.3)),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 8)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(10)),
                child: Icon(icon, color: iconColor, size: 18),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 15,
                            fontWeight: FontWeight.w700, color: _C.textHi)),
                    const SizedBox(height: 4),
                    Text(subtitle,
                        style: const TextStyle(fontFamily: 'Inter', fontSize: 12.5,
                            color: _C.textMid, height: 1.5)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          GestureDetector(
            onTap: () { HapticFeedback.lightImpact(); onTap(); },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: buttonColor.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: buttonColor.withValues(alpha: 0.2)),
              ),
              child: Text(buttonLabel,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontFamily: 'Inter', fontSize: 13.5,
                      fontWeight: FontWeight.w600, color: buttonColor)),
            ),
          ),
        ],
      ),
    );
  }

  // ── Delete Account Card ──────────────────────────────────────────────────────
  Widget _buildDeleteAccountCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _C.errorContainer.withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _C.onErrorContainer.withValues(alpha: 0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.delete_forever_outlined, color: _C.onErrorContainer, size: 20),
              SizedBox(width: 10),
              Text('Delete Account',
                  style: TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 16,
                      fontWeight: FontWeight.w700, color: _C.onErrorContainer)),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Permanently delete your account and all associated data. '
            'You have a 7-day grace period to cancel before your data is '
            'irreversibly removed from our servers.',
            style: TextStyle(fontFamily: 'Inter', fontSize: 12.5,
                color: _C.onErrorContainer, height: 1.5),
          ),
          const SizedBox(height: 14),
          GestureDetector(
            onTap: () {
              HapticFeedback.heavyImpact();
              _confirmDelete(
                title: 'Delete Account?',
                description: 'This will schedule permanent deletion of your account and all data in 7 days.\n\nYou can cancel within this period by returning to this screen.\n\nAfter 7 days, this CANNOT be reversed.',
                action: 'delete_account',
                buttonLabel: 'Schedule Deletion',
                isDestructive: true,
              );
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: _C.error,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text('Delete Account',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontFamily: 'Inter', fontSize: 13.5,
                      fontWeight: FontWeight.w600, color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }

  // ── Legal Links ──────────────────────────────────────────────────────────────
  Widget _buildLegalLinks() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _legalLink('Privacy Policy'),
        const SizedBox(width: 8),
        const Text('·', style: TextStyle(color: _C.outlineVariant)),
        const SizedBox(width: 8),
        _legalLink('Terms of Use'),
        const SizedBox(width: 8),
        const Text('·', style: TextStyle(color: _C.outlineVariant)),
        const SizedBox(width: 8),
        _legalLink('DPDP Act'),
      ],
    );
  }

  Widget _legalLink(String label) {
    return GestureDetector(
      onTap: () {},
      child: Text(label,
          style: const TextStyle(fontFamily: 'Inter', fontSize: 12,
              color: _C.primaryContainer, fontWeight: FontWeight.w500,
              decoration: TextDecoration.underline,
              decorationColor: _C.primaryContainer)),
    );
  }

  // ── Actions ──────────────────────────────────────────────────────────────────
  Future<void> _exportData() async {
    setState(() => _isExporting = true);
    try {
      final response = await Supabase.instance.client.functions.invoke(
        'user_data_vault',
        body: {'action': 'export_data'},
      );

      if (response.status == 200 && response.data != null) {
        final data = (response.data as Map<String, dynamic>)['data'];
        final jsonStr = const JsonEncoder.withIndent('  ').convert(data);

        // Save to device documents directory
        final dir = await getApplicationDocumentsDirectory();
        final timestamp = DateTime.now().toIso8601String().replaceAll(':', '-').split('.').first;
        final file = File('${dir.path}/govcareer_export_$timestamp.json');
        await file.writeAsString(jsonStr);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Data exported to: ${file.path}'),
              backgroundColor: _C.green,
              behavior: SnackBarBehavior.floating,
              duration: const Duration(seconds: 6),
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Export failed: $e'),
            backgroundColor: _C.error,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isExporting = false);
    }
  }

  Future<void> _confirmDelete({
    required String title,
    required String description,
    required String action,
    required String buttonLabel,
    bool isDestructive = false,
  }) async {
    final confirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        backgroundColor: _C.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Icon(isDestructive ? Icons.warning_amber_rounded : Icons.info_outline,
                color: isDestructive ? _C.error : _C.onAmber, size: 22),
            const SizedBox(width: 10),
            Expanded(child: Text(title,
                style: const TextStyle(fontFamily: 'Hanken Grotesk', fontSize: 18,
                    fontWeight: FontWeight.w700, color: _C.textHi))),
          ],
        ),
        content: Text(description,
            style: const TextStyle(fontFamily: 'Inter', fontSize: 14,
                color: _C.textMid, height: 1.6)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel',
                style: TextStyle(fontFamily: 'Inter', color: _C.textMid,
                    fontWeight: FontWeight.w600)),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: isDestructive ? _C.error : _C.onAmber,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: Text(buttonLabel,
                style: const TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    setState(() => _isDeleting = true);
    try {
      final response = await Supabase.instance.client.functions.invoke(
        'user_data_vault',
        body: {'action': action},
      );

      final msg = (response.data as Map<String, dynamic>?)?['message'] as String? ?? 'Done';
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(msg),
            backgroundColor: isDestructive ? _C.error : _C.green,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Action failed: $e'),
            backgroundColor: _C.error,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isDeleting = false);
    }
  }
}
