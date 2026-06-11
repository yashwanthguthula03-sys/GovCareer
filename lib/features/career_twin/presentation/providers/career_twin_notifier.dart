// lib/features/career_twin/presentation/providers/career_twin_notifier.dart
//
// ─── Feature-First Clean Architecture ───────────────────────────────────────
// Feature : career_twin
// Layer   : Presentation → Providers
//
// CareerTwinNotifier owns the full lifecycle of [CareerTwinEntity] state.
//
// ### Platform transparency
// This file contains NO platform-specific code (no kIsWeb, no dart:io).
// Platform differences are handled entirely at the data layer:
//   • providers.dart exports providers_native.dart on native (Isar)
//   • providers.dart exports providers_web.dart  on web   (in-memory)
// The notifier calls [careerTwinRepositoryProvider] identically on both.
//
// ### Persistence contract
// Every mutation calls the repository AFTER emitting AsyncData so the UI
// animates immediately regardless of storage I/O duration.
//
// Code generation:
//   Run `dart run build_runner build --delete-conflicting-outputs` to
//   regenerate career_twin_notifier.g.dart.
//
// Generated provider name: careerTwinNotifierProvider
// ────────────────────────────────────────────────────────────────────────────

import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:careeros_mobile/core/network/ai_orchestrator.dart';
import 'package:careeros_mobile/features/career_twin/data/providers.dart';
import 'package:careeros_mobile/features/career_twin/data/repositories/career_twin_repository_interface.dart';
import 'package:careeros_mobile/features/career_twin/domain/entities/career_twin_entity.dart';
import 'package:careeros_mobile/features/career_twin/domain/services/readiness_engine.dart';

part 'career_twin_notifier.g.dart';

@riverpod
class CareerTwinNotifier extends _$CareerTwinNotifier {
  // ─── Constants ─────────────────────────────────────────────────────────────

  static const String _userId = 'user-careeros-001';

  static const CareerTwinEntity _defaultEntity = CareerTwinEntity(
    id:            'twin-careeros-001',
    userId:        _userId,
    currentRole:   '3rd Year B.Tech CSE Student',
    targetRole:    'Software Engineer (Germany/Japan)',
    targetCountry: 'Germany/Japan',
    skills:        ['Java', 'Spring Boot', 'SQL', 'DSA'],
    careerScore:   45,
  );

  static const int _scorePerSkillAdded   = 5;
  static const int _scorePerSkillRemoved = 5;
  static const int _scorePerSimulation   = 15;
  static const int _minScore             = 0;
  static const int _maxScore             = 100;

  // ─── AI Insight ────────────────────────────────────────────────────────────

  String _lastAiInsight =
      'Your Career Twin is ready. Add skills to close the gap to your target '
      'role, or tap "Simulate AI Growth" to generate a personalised '
      'international career acceleration plan.';

  String get lastAiInsight => _lastAiInsight;

  // ─── Build ─────────────────────────────────────────────────────────────────

  /// Bootstraps state from the repository.
  ///
  /// On native: reads from Isar; seeds on first launch.
  /// On web: [careerTwinRepositoryProvider] supplies [_InMemoryCareerTwinRepository].
  ///   getTwin returns null → seeds _defaultEntity into in-memory store.
  ///   Subsequent in-session calls return the stored entity.
  @override
  Future<CareerTwinEntity> build() async {
    final CareerTwinRepository repository =
        await ref.watch(careerTwinRepositoryProvider.future);

    final CareerTwinEntity? persisted = await repository.getTwin(_userId);

    if (persisted != null) return persisted;

    // First launch (native) or fresh page load (web): seed the default entity.
    final engine = ReadinessEngine();
    final seededEntity = _defaultEntity.copyWith(
      careerScore: engine.calculateScore(_defaultEntity),
    );
    
    await repository.saveTwin(seededEntity);
    return seededEntity;
  }

  // ─── Internal: persist helper ─────────────────────────────────────────────

  /// Persists [entity] through the platform-appropriate repository.
  /// On web this is an in-memory write; on native it's an Isar write.
  /// Errors are swallowed — in-memory state is already correct.
  Future<void> _persist(CareerTwinEntity entity) async {
    try {
      final CareerTwinRepository repo =
          await ref.read(careerTwinRepositoryProvider.future);
      await repo.saveTwin(entity);
    } catch (_) {}
  }

  // ─── Action: Simulate AI Growth ───────────────────────────────────────────

  /// Runs a full AI-powered career growth cycle.
  ///
  ///   1. Preserves previous data via `AsyncLoading.copyWithPrevious`.
  ///   2. Dispatches high-complexity prompt to [AiOrchestrator] (PII masked).
  ///   3. Stores [AiResponse.content] as [_lastAiInsight].
  ///   4. Adds [_scorePerSimulation] (15 pts), clamped to [0, 100].
  ///   5. Persists and emits new AsyncData.
  Future<void> simulateCareerGrowth() async {
    final AsyncData<CareerTwinEntity>? snapshot = state.asData;
    if (snapshot == null) return;

    final CareerTwinEntity current = snapshot.value;
    state = const AsyncLoading<CareerTwinEntity>().copyWithPrevious(snapshot);

    try {
      const AiOrchestrator orchestrator = AiOrchestrator();

      final AiResponse aiResponse = await orchestrator.routeIntent(
        input: 'Analyse my profile and generate a targeted international career '
            'growth plan for transitioning from "${current.currentRole}" to '
            '"${current.targetRole}". '
            'My current readiness score is ${current.careerScore}/100 and '
            'my current skills are: ${current.skills.join(', ')}.',
        complexity: 'high',
      );

      _lastAiInsight = aiResponse.content;

      final CareerTwinEntity updated = current.copyWith(
        careerScore: (current.careerScore + _scorePerSimulation)
            .clamp(_minScore, _maxScore),
      );

      // Fire-and-forget: UI updates instantly; persist completes in background.
      _persist(updated);

      state = AsyncData<CareerTwinEntity>(updated);
    } catch (error, stackTrace) {
      state = AsyncError<CareerTwinEntity>(error, stackTrace)
          .copyWithPrevious(snapshot);
    }
  }

  // ─── Action: Add Skill ────────────────────────────────────────────────────

  /// Appends [newSkill] and adds [_scorePerSkillAdded] (5 pts), capped at 100.
  /// Guards: empty string, case-insensitive duplicate.
  Future<void> addSkill(String newSkill) async {
    final CareerTwinEntity? current = state.value;
    if (current == null) return;

    final String trimmed = newSkill.trim();
    if (trimmed.isEmpty) return;

    final bool alreadyExists = current.skills
        .any((s) => s.toLowerCase() == trimmed.toLowerCase());
    if (alreadyExists) return;

    final CareerTwinEntity updated = current.copyWith(
      skills:      [...current.skills, trimmed],
    );

    final engine = ReadinessEngine();
    final oldBaseScore = engine.calculateScore(current);
    final accumulatedPoints = current.careerScore - oldBaseScore;

    final newBaseScore = engine.calculateScore(updated);
    final finalScore = (newBaseScore + accumulatedPoints).clamp(_minScore, _maxScore);

    final finalUpdated = updated.copyWith(careerScore: finalScore);
    
    state = AsyncData<CareerTwinEntity>(finalUpdated);
    _persist(finalUpdated);
  }

  // ─── Action: Remove Skill ─────────────────────────────────────────────────

  /// Removes [skill] and deducts [_scorePerSkillRemoved] (5 pts), floored at 0.
  /// Guards: not in data state, skill not present, last-skill protection.
  Future<void> removeSkill(String skill) async {
    final CareerTwinEntity? current = state.value;
    if (current == null) return;

    if (current.skills.length <= 1) return;
    if (!current.skills.contains(skill)) return;

    final CareerTwinEntity updated = current.copyWith(
      skills:      current.skills.where((s) => s != skill).toList(),
    );

    final engine = ReadinessEngine();
    final oldBaseScore = engine.calculateScore(current);
    final accumulatedPoints = current.careerScore - oldBaseScore;

    final newBaseScore = engine.calculateScore(updated);
    final finalScore = (newBaseScore + accumulatedPoints).clamp(_minScore, _maxScore);

    final finalUpdated = updated.copyWith(careerScore: finalScore);

    state = AsyncData<CareerTwinEntity>(finalUpdated);
    _persist(finalUpdated);
  }

  // ─── Action: Apply External Score Delta ───────────────────────────────────

  /// Applies a score delta dispatched by an external feature module.
  ///
  /// Called by [IncomeStreamNotifier.toggleStream] when an income stream is
  /// activated (+) or deactivated (−). The score is clamped to [0, 100].
  ///
  /// This method is the receiving end of the cross-feature communication:
  ///   income_streams (presentation) → career_twin (presentation)
  ///
  /// Follows the same optimistic + background-persist pattern as [addSkill].
  void applyExternalScoreDelta(int delta) {
    final CareerTwinEntity? current = state.value;
    if (current == null || delta == 0) return;

    final CareerTwinEntity updated = current.copyWith(
      careerScore: (current.careerScore + delta).clamp(_minScore, _maxScore),
    );

    state = AsyncData<CareerTwinEntity>(updated);
    _persist(updated);
  }

  // ─── Action: Complete Mission ──────────────────────────────────────────────

  /// Called when the user checks off a daily mission.
  /// Boosts the score by 2 points, strictly clamped.
  void completeMission() {
    final CareerTwinEntity? current = state.value;
    if (current == null) return;

    final updated = current.copyWith(
      careerScore: (current.careerScore + 2).clamp(_minScore, _maxScore),
    );

    state = AsyncData<CareerTwinEntity>(updated);
    _persist(updated);
  }

  // ─── Action: Switch Track ──────────────────────────────────────────────────

  /// Switches the user's career track between Software and Government paths.
  /// Updates target goals and seeds a starter skill list.
  Future<void> switchTrack(String trackType) async {
    final CareerTwinEntity? current = state.value;
    if (current == null) return;

    CareerTwinEntity updated;
    if (trackType == 'GOVERNMENT') {
      updated = current.copyWith(
        targetRole: 'SSC CGL / Banking',
        targetCountry: 'Central Government',
        skills: ['Quant', 'Reasoning', 'English'],
      );
    } else {
      updated = current.copyWith(
        targetRole: 'Software Engineer (Germany/Japan)',
        targetCountry: 'Germany/Japan',
        skills: ['Java', 'Spring Boot', 'SQL', 'DSA'],
      );
    }

    final engine = ReadinessEngine();
    updated = updated.copyWith(careerScore: engine.calculateScore(updated));

    state = AsyncData<CareerTwinEntity>(updated);
    _persist(updated);
  }
}
