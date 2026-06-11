import 'package:flutter/material.dart';

/// Saved Jobs Screen — Stitch "Saved" tab destination
class SavedJobsScreen extends StatelessWidget {
  const SavedJobsScreen({super.key});

  static const Color _bg = Color(0xFFF8F9FB);
  static const Color _primary = Color(0xFF003D9B);
  static const Color _primaryContainer = Color(0xFF0052CC);
  static const Color _textHi = Color(0xFF191C1E);
  static const Color _textMid = Color(0xFF434654);
  static const Color _surface = Color(0xFFFFFFFF);
  static const Color _outlineVariant = Color(0xFFC3C6D6);
  static const Color _surfaceContainerLow = Color(0xFFF3F4F6);
  static const Color _surfaceVariant = Color(0xFFE1E2E4);
  static const Color _errorContainer = Color(0xFFFFDAD6);
  static const Color _onErrorContainer = Color(0xFF93000A);
  static const Color _tertiary = Color(0xFF004E32);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _bg,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        title: const Text(
          'Saved Jobs',
          style: TextStyle(
            fontFamily: 'Hanken Grotesk',
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: _primary,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list, color: _textMid),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        children: [
          _buildSavedCard(
            orgAbbr: 'SSC',
            title: 'Assistant Section Officer',
            org: 'Staff Selection Commission',
            location: 'All India',
            salary: '₹44,900 - ₹1,42,400',
            deadline: 'Ends in 2 days',
            isUrgent: true,
          ),
          const SizedBox(height: 12),
          _buildSavedCard(
            orgAbbr: 'NIC',
            title: "Scientist 'B'",
            org: 'National Informatics Centre',
            location: 'New Delhi',
            salary: '₹56,100 - ₹1,77,500',
            deadline: 'Last Date: 15 Dec',
            isUrgent: false,
          ),
          const SizedBox(height: 12),
          _buildSavedCard(
            orgAbbr: 'DRDO',
            title: 'Junior Research Fellow',
            org: 'Defence R&D Organisation',
            location: 'Bengaluru',
            salary: '₹31,000/month',
            deadline: 'Last Date: 28 Dec',
            isUrgent: false,
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _buildSavedCard({
    required String orgAbbr,
    required String title,
    required String org,
    required String location,
    required String salary,
    required String deadline,
    required bool isUrgent,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _outlineVariant.withValues(alpha: 0.4)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          )
        ],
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
                decoration: BoxDecoration(
                  color: _surfaceVariant.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: _outlineVariant.withValues(alpha: 0.3)),
                ),
                child: Center(
                  child: Text(
                    orgAbbr,
                    style: const TextStyle(
                      fontFamily: 'Hanken Grotesk',
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: _primaryContainer,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontFamily: 'Hanken Grotesk',
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: _textHi,
                      ),
                    ),
                    Text(
                      org,
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 13,
                        color: _textMid,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.bookmark, color: _primary, size: 22),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildTag(Icons.location_on, location),
              _buildTag(Icons.payments_outlined, salary),
              _buildUrgencyTag(deadline, isUrgent),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Divider(height: 1),
          ),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: _outlineVariant),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: const Text(
                    'Remove',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w600,
                      color: _textMid,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: const Text(
                    'View Details',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTag(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: _surfaceContainerLow,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: _textMid),
          const SizedBox(width: 4),
          Text(
            text,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: _textMid,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUrgencyTag(String text, bool isUrgent) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: isUrgent ? _errorContainer.withValues(alpha: 0.5) : _surfaceContainerLow,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.timer_outlined, size: 13, color: isUrgent ? _onErrorContainer : _tertiary),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: isUrgent ? _onErrorContainer : _tertiary,
            ),
          ),
        ],
      ),
    );
  }
}
