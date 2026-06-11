// lib/features/income_streams/domain/entities/income_stream_entity.dart
//
// ─── Feature-First Clean Architecture ───────────────────────────────────────
// Feature : income_streams
// Layer   : Domain → Entities
//
// PURE DART — no Flutter, no Isar, no Riverpod imports.
// The domain layer is the innermost ring of the architecture and must have
// zero outward dependencies.
// ────────────────────────────────────────────────────────────────────────────

// ─────────────────────────────────────────────────────────────────────────────
// COMPANION: Difficulty Level Constants
// ─────────────────────────────────────────────────────────────────────────────

/// Defines the valid string values for [IncomeStreamEntity.difficultyLevel].
///
/// Using an `abstract final class` with `static const` members gives compile-
/// time safety and IDE autocompletion without introducing an enum dependency
/// that would require conversion when persisting to a database or REST API.
///
/// ### Valid values
/// - [DifficultyLevel.easy]     — Low barrier to entry; achievable within days.
/// - [DifficultyLevel.moderate] — Requires skill-building over weeks/months.
/// - [DifficultyLevel.difficult] — Long-horizon, high-capital, or high-skill.
abstract final class DifficultyLevel {
  static const String easy      = 'Easy';
  static const String moderate  = 'Moderate';
  static const String difficult = 'Difficult';

  /// All valid difficulty values, ordered from lowest to highest barrier.
  static const List<String> values = [easy, moderate, difficult];

  /// Returns `true` if [value] is one of the three recognised difficulty levels.
  static bool isValid(String value) => values.contains(value);
}

// ─────────────────────────────────────────────────────────────────────────────
// ENTITY
// ─────────────────────────────────────────────────────────────────────────────

/// Represents a single income stream opportunity tracked by the user.
///
/// An income stream is a monetisation pathway that the user is either actively
/// pursuing ([isActive] = true) or has bookmarked for future consideration
/// ([isActive] = false).
///
/// ### Difficulty classification
/// [difficultyLevel] must be one of the [DifficultyLevel] constants.
/// The value is stored as a plain [String] to ensure zero serialisation
/// friction when persisting to Isar, a REST API, or SharedPreferences.
///
/// ### Immutability
/// All fields are `final`. Use [copyWith] to produce updated instances inside
/// state management code (Riverpod notifiers, StatefulWidget setState, etc.).
class IncomeStreamEntity {
  // ─── Fields ───────────────────────────────────────────────────────────────

  /// Globally unique identifier for this income stream record (UUID v4 or
  /// any stable string key).
  final String id;

  /// Human-readable name of the income stream opportunity.
  /// Examples: "Short Form Video Editing", "Tech Startup".
  final String title;

  /// The effort and expertise tier for this stream.
  /// Must be one of [DifficultyLevel.easy], [DifficultyLevel.moderate], or
  /// [DifficultyLevel.difficult]. Validated at construction via assertion.
  final String difficultyLevel;

  /// Whether the user is actively pursuing this income stream.
  ///
  /// `true`  — the user has toggled this stream ON; it is a live venture.
  /// `false` — the stream is bookmarked but not yet active.
  final bool isActive;

  // ─── Constructor ──────────────────────────────────────────────────────────

  const IncomeStreamEntity({
    required this.id,
    required this.title,
    required this.difficultyLevel,
    required this.isActive,
  }) : assert(
          difficultyLevel == DifficultyLevel.easy ||
              difficultyLevel == DifficultyLevel.moderate ||
              difficultyLevel == DifficultyLevel.difficult,
          'difficultyLevel must be one of DifficultyLevel.easy, '
          'DifficultyLevel.moderate, or DifficultyLevel.difficult. '
          'Received: "$difficultyLevel".',
        );

  // ─── CopyWith ─────────────────────────────────────────────────────────────

  /// Returns a new [IncomeStreamEntity] with the specified fields replaced.
  /// All unspecified fields retain their current values.
  IncomeStreamEntity copyWith({
    String? id,
    String? title,
    String? difficultyLevel,
    bool? isActive,
  }) {
    return IncomeStreamEntity(
      id:              id              ?? this.id,
      title:           title           ?? this.title,
      difficultyLevel: difficultyLevel ?? this.difficultyLevel,
      isActive:        isActive        ?? this.isActive,
    );
  }

  // ─── Value Equality ───────────────────────────────────────────────────────

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! IncomeStreamEntity) return false;
    return id              == other.id             &&
           title           == other.title           &&
           difficultyLevel == other.difficultyLevel &&
           isActive        == other.isActive;
  }

  @override
  int get hashCode => Object.hash(id, title, difficultyLevel, isActive);

  // ─── Debug ────────────────────────────────────────────────────────────────

  @override
  String toString() =>
      'IncomeStreamEntity('
      'id: $id, '
      'title: "$title", '
      'difficultyLevel: $difficultyLevel, '
      'isActive: $isActive'
      ')';
}
