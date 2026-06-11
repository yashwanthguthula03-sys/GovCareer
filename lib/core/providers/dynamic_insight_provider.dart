// lib/core/providers/dynamic_insight_provider.dart
//
// ─── Cross-Feature Intelligence Layer ────────────────────────────────────────
// Layer  : Core → Providers
//
// A pure derived Provider<String> that bridges career_twin and income_streams
// state to generate contextually accurate, personalised career insights.
//
// Watches both async notifiers. Recalculates every time EITHER changes —
// score update, skill addition, or income stream toggle all trigger a fresh
// insight string, which flows to _AiInsightCard via AnimatedSwitcher in
// career_dashboard_screen.dart.
//
// ### No code generation needed
// This file uses the plain `Provider` constructor from flutter_riverpod.
// No `@riverpod` annotation or `build_runner` required.
// ────────────────────────────────────────────────────────────────────────────

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:careeros_mobile/features/career_twin/domain/entities/career_twin_entity.dart';
import 'package:careeros_mobile/features/career_twin/presentation/providers/career_twin_notifier.dart';
import 'package:careeros_mobile/features/income_streams/domain/entities/income_stream_entity.dart';
import 'package:careeros_mobile/features/income_streams/presentation/providers/income_stream_notifier.dart';

// ─── Fallback string used while notifiers are loading ─────────────────────────

const String _loadingInsight =
    'Career Twin initialising… Your personalised intelligence is loading.';

// ─── Provider Definition ──────────────────────────────────────────────────────

/// Derives a dynamic career insight string from live [CareerTwinEntity] and
/// [List<IncomeStreamEntity>] state.
///
/// ### Reactivity
/// Watches [careerTwinNotifierProvider] and [incomeStreamNotifierProvider].
/// Every toggle, skill add/remove, or score change automatically recomputes
/// this provider and propagates the new string to any listening widget.
///
/// ### Condition priority (evaluated in order)
/// 1. **Personal Brand active** — highest priority specific praise.
/// 2. **Score < 50** — foundation-phase advice with country-specific tips.
/// 3. **Score ≥ 50 + zero active streams** — monetisation nudge.
/// 4. **Score ≥ 50 + active streams** — momentum / milestone insight.
final dynamicInsightProvider = Provider<String>((ref) {
  final asyncTwin    = ref.watch(careerTwinNotifierProvider);
  final asyncStreams  = ref.watch(incomeStreamNotifierProvider);

  final CareerTwinEntity? twin = asyncTwin.valueOrNull;
  if (twin == null) return _loadingInsight;

  final List<IncomeStreamEntity> streams = asyncStreams.valueOrNull ?? [];
  return _computeInsight(twin, streams);
});

// ─── Core Insight Logic ───────────────────────────────────────────────────────

String _computeInsight(
  CareerTwinEntity twin,
  List<IncomeStreamEntity> streams,
) {
  final role = twin.targetRole.toLowerCase();
  final country = twin.targetCountry.toLowerCase();
  final isGovernment = role.contains('government') || role.contains('ssc') ||
                       country.contains('government') || country.contains('ssc');

  if (isGovernment) {
    return 'Readiness at ${twin.careerScore}/100 — Foundation phase. Begin with Tier 1 Speed and Accuracy metrics in Quant and Reasoning.';
  }

  final List<IncomeStreamEntity> activeStreams =
      streams.where((s) => s.isActive).toList();

  // ── Condition 3: Personal Brand (is-diff-003) is active ─────────────────
  // Highest priority — specific, rewarding, actionable insight.
  final bool personalBrandActive =
      activeStreams.any((s) => s.id == 'is-diff-003');

  if (personalBrandActive) {
    return 'Personal Brand (Content Creation) is live — this is a strategic '
        'unlock for your ${twin.targetRole} goal. Pivot 20% of your content '
        'toward international tech culture: document your ${_topSkills(twin)} '
        'journey in English and engage with Berlin and Tokyo engineering '
        'communities. International recruiters actively source talent from '
        'authentic builders. Your content is your visa letter.';
  }

  // ── Condition 1: Readiness score < 50 ───────────────────────────────────
  // Foundation phase — focus on core skills before monetising.
  if (twin.careerScore < 50) {
    final bool targetGermany = twin.targetRole.toLowerCase().contains('germany');
    final String countryTip = targetGermany
        ? 'For Germany, add Spring Boot microservices and system design — '
          'fintech hubs like Berlin demand this stack for senior roles.'
        : 'For Japan, JLPT N3 certification measurably raises your hiring score '
          'with domestic tech firms that value demonstrated cultural commitment.';

    return 'Readiness at ${twin.careerScore}/100 — foundation phase. '
        'Your ${_topSkills(twin)} base is solid. $countryTip '
        'Each skill you add here scores +5 and converts you from an applicant '
        'to a concrete candidate on the international market.';
  }

  // ── Condition 2: Score ≥ 50 + zero active income streams ────────────────
  // Ready to monetise — push them toward a Moderate stream.
  if (activeStreams.isEmpty) {
    final bool targetGermany = twin.targetRole.toLowerCase().contains('germany');
    final String visaName = targetGermany ? 'Chancenkarte' : 'HSFP visa';

    return 'Score: ${twin.careerScore}/100 — you are ready to monetise! '
        'Your ${_topSkills(twin)} skillset maps directly to Moderate-tier '
        'income streams. Activate "AI Content Agency" or "LinkedIn Growth Expert" '
        'to generate ₹50K–₹1.5L/mo. That capital directly funds your $visaName '
        'application, relocation flights, and first month in your target city.';
  }

  // ── Condition 4: Score ≥ 50 + active streams → momentum insight ─────────
  final String activeNames = activeStreams
      .take(2)
      .map((s) => s.title)
      .join(' & ');

  return 'Strong momentum: ${twin.careerScore}/100 readiness + '
      '${activeStreams.length} active income stream'
      '${activeStreams.length > 1 ? 's' : ''} ($activeNames). '
      'You are in execution mode. Next unlock: hit 80/100 readiness + '
      '2 simultaneous streams to qualify for CareerOS global placement '
      'network — direct introductions to ${twin.targetRole} hiring managers.';
}

// ─── Helpers ──────────────────────────────────────────────────────────────────

String _topSkills(CareerTwinEntity twin) {
  final skills = twin.skills.take(3).toList();
  if (skills.isEmpty) return 'core';
  if (skills.length == 1) return skills.first;
  final last = skills.removeLast();
  return '${skills.join(', ')} & $last';
}
