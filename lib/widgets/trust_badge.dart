import 'package:flutter/material.dart';

class TrustBadge extends StatelessWidget {
  final String verificationStatus;
  final String sourceDomain;

  const TrustBadge({
    super.key, 
    required this.verificationStatus,
    this.sourceDomain = "ssc.nic.in",
  });

  @override
  Widget build(BuildContext context) {
    if (verificationStatus == 'unverified') {
      return const Text(
        "Source Under Verification",
        style: TextStyle(
          color: Color(0xFF64748B),
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9), // Slate 100
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE2E8F0)), // Slate 200
      ),
      child: Row(
        children: [
          const Icon(Icons.verified, size: 14, color: Color(0xFF16A34A)),
          const SizedBox(width: 6),
          const Text(
            "Verified Official Notification",
            style: TextStyle(
              color: Color(0xFF16A34A),
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 8),
          const Text("•", style: TextStyle(color: Color(0xFF64748B), fontSize: 12)),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              "Source: $sourceDomain",
              style: const TextStyle(
                color: Color(0xFF64748B),
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
