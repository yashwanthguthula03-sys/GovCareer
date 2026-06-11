import 'package:flutter/material.dart';
import 'package:careeros_mobile/core/theme/app_theme.dart';

class RealityIntelligenceCard extends StatelessWidget {
  final List<String> misconceptions;
  final List<String> groundReality;

  const RealityIntelligenceCard({
    super.key,
    required this.misconceptions,
    required this.groundReality,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.darkSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.darkBorder, width: 1),
      ),
      child: Column(
        children: [
          _buildSection(
            title: "Misconceptions",
            items: misconceptions,
            icon: Icons.close_rounded,
            iconColor: Colors.redAccent,
            bgColor: Colors.redAccent.withOpacity(0.05),
          ),
          const Divider(height: 1, color: AppTheme.darkBorder),
          _buildSection(
            title: "Ground Reality",
            items: groundReality,
            icon: Icons.check_circle_outline_rounded,
            iconColor: AppTheme.primaryColor,
            bgColor: AppTheme.primaryColor.withOpacity(0.05),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required List<String> items,
    required IconData icon,
    required Color iconColor,
    required Color bgColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.vertical(
          top: title == "Misconceptions" ? const Radius.circular(16) : Radius.zero,
          bottom: title == "Ground Reality" ? const Radius.circular(16) : Radius.zero,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: iconColor, size: 20),
              const SizedBox(width: 8),
              Text(
                title.toUpperCase(),
                style: TextStyle(
                  color: iconColor,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...items.map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 6, right: 12),
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: iconColor.withOpacity(0.5),
                    shape: BoxShape.circle,
                  ),
                ),
                Expanded(
                  child: Text(
                    item,
                    style: const TextStyle(
                      color: AppTheme.darkTextHi,
                      fontSize: 15,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }
}
