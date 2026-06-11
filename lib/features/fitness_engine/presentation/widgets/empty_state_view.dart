import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:careeros_mobile/core/theme/app_theme.dart';

class EmptyStateView extends StatelessWidget {
  final VoidCallback onClearFilters;

  const EmptyStateView({super.key, required this.onClearFilters});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 64, horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(0.05),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.search_off_rounded,
              size: 64,
              color: AppTheme.primaryColor,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            "No Opportunities Found",
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.darkTextHi,
                  fontSize: 18,
                ),
          ),
          const SizedBox(height: 8),
          const Text(
            "Try adjusting your filters or search terms to find matching results.",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppTheme.darkTextMid,
              fontSize: 14,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 32),
          OutlinedButton.icon(
            onPressed: () {
              HapticFeedback.lightImpact();
              onClearFilters();
            },
            icon: const Icon(Icons.refresh, size: 18),
            label: const Text("Clear Filters", style: TextStyle(fontWeight: FontWeight.bold)),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppTheme.primaryColor,
              side: const BorderSide(color: AppTheme.primaryColor),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),
        ],
      ),
    );
  }
}
