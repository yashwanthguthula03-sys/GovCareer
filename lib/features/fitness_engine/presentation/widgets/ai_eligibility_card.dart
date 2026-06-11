import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:careeros_mobile/core/theme/app_theme.dart';
import 'package:careeros_mobile/domain/models/job_entity.dart';

enum EligibilityState { initial, loading, success, warning, error }

class AiEligibilityCard extends StatefulWidget {
  final JobEntity job;

  const AiEligibilityCard({super.key, required this.job});

  @override
  State<AiEligibilityCard> createState() => _AiEligibilityCardState();
}

class _AiEligibilityCardState extends State<AiEligibilityCard> {
  EligibilityState _state = EligibilityState.initial;
  String _resultMessage = "";

  Future<void> _runAiCheck() async {
    setState(() {
      _state = EligibilityState.loading;
    });

    // Simulate AI API evaluation delay
    await Future.delayed(const Duration(milliseconds: 1500));

    // Simulate 3 possible states randomly (in reality, this hits Riverpod + Supabase)
    final random = Random().nextInt(3);
    
    HapticFeedback.mediumImpact();

    setState(() {
      if (random == 0) {
        _state = EligibilityState.success;
        _resultMessage = "You are perfectly eligible. You meet the age and education criteria.";
      } else if (random == 1) {
        _state = EligibilityState.warning;
        _resultMessage = "Partially Eligible. Requires specific final-year marks confirmation.";
      } else {
        _state = EligibilityState.error;
        _resultMessage = "Not Eligible. Maximum age limit exceeded.";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Color borderColor;
    Color bgColor;

    switch (_state) {
      case EligibilityState.success:
        borderColor = AppTheme.success;
        bgColor = AppTheme.success.withOpacity(0.05);
        break;
      case EligibilityState.warning:
        borderColor = AppTheme.warning;
        bgColor = AppTheme.warning.withOpacity(0.05);
        break;
      case EligibilityState.error:
        borderColor = AppTheme.danger;
        bgColor = AppTheme.danger.withOpacity(0.05);
        break;
      case EligibilityState.initial:
      case EligibilityState.loading:
      default:
        borderColor = AppTheme.primaryColor;
        bgColor = AppTheme.primaryColor.withOpacity(0.05);
        break;
    }

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor.withOpacity(0.5), width: 1.5),
        boxShadow: [
          if (_state == EligibilityState.initial)
            BoxShadow(
              color: AppTheme.primaryColor.withOpacity(0.1),
              blurRadius: 20,
              spreadRadius: -5,
            )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text("✨", style: TextStyle(fontSize: 20)),
              const SizedBox(width: 8),
              Text(
                "Am I Eligible for this?",
                style: TextStyle(
                  color: _state == EligibilityState.initial ? AppTheme.primaryColor : borderColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            _state == EligibilityState.initial || _state == EligibilityState.loading
                ? "Let CareerOS AI check your profile against official notification rules."
                : _resultMessage,
            style: const TextStyle(
              color: AppTheme.darkTextHi,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 24),
          if (_state == EligibilityState.initial || _state == EligibilityState.loading)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _state == EligibilityState.loading ? null : _runAiCheck,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor,
                  foregroundColor: AppTheme.darkSurface,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: _state == EligibilityState.loading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(color: AppTheme.darkSurface, strokeWidth: 2),
                      )
                    : const Text("Run AI Check", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ),
          if (_state != EligibilityState.initial && _state != EligibilityState.loading)
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: _runAiCheck,
                style: OutlinedButton.styleFrom(
                  foregroundColor: borderColor,
                  side: BorderSide(color: borderColor),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text("Re-run Check", style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            )
        ],
      ),
    );
  }
}
