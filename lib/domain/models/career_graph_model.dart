import 'package:isar/isar.dart';

part 'career_graph_model.g.dart';

// ─────────────────────────────────────────────────────────────────────────────
// CareerGraphModel — Layer 2.5: Personal Career Intelligence State.
//
// Mirrors Supabase `career_graph` table.
// Contains derived intelligence about the user's interests, prep streams,
// and career goals. Recomputed by CareerGraphEngine from career_events.
// ─────────────────────────────────────────────────────────────────────────────
@collection
class CareerGraphModel {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String userId;

  // ── Sector Interest ────────────────────────────────────────────────────────
  /// Active tracked sectors, ordered by interest score descending.
  /// e.g., ['railway', 'banking', 'ssc']
  late List<String> trackedSectors;

  /// JSON-encoded interest scores per sector.
  /// e.g., '{"railway": 85, "banking": 70, "ssc": 60}'
  /// Recomputed when new career events are recorded.
  late String sectorInterestScoresJson;

  // ── Preparation ───────────────────────────────────────────────────────────
  /// Active exam preparation streams.
  /// e.g., ['SSC CGL', 'IBPS PO']
  late List<String> preparationStreams;

  /// JSON-encoded list of exam attempt records.
  /// e.g., '[{"exam":"SSC CGL 2024","tier":"Tier-1","score":142,"rank":1204}]'
  late String examAttemptsJson;

  // ── Career Goals ──────────────────────────────────────────────────────────
  /// Explicit career goals set by the user.
  /// e.g., ['IAS', 'SBI PO', 'SSC CGL']
  late List<String> careerGoals;

  // ── Graph Health ──────────────────────────────────────────────────────────
  late DateTime lastComputedAt;
  late int totalEventsProcessed;
  late bool synced;

  // ─────────────────────────────────────────────────────────────────────────
  // Computed helpers (Isar ignores getters)
  // ─────────────────────────────────────────────────────────────────────────

  /// Returns decoded sector interest scores map.
  @ignore
  Map<String, int> get sectorInterestScores {
    try {
      final raw = sectorInterestScoresJson;
      if (raw.isEmpty || raw == '{}') return {};
      // Simple manual parse for the flat string map
      final decoded = <String, int>{};
      final stripped = raw.replaceAll('{', '').replaceAll('}', '').trim();
      if (stripped.isEmpty) return {};
      for (final pair in stripped.split(',')) {
        final parts = pair.split(':');
        if (parts.length == 2) {
          final key = parts[0].trim().replaceAll('"', '');
          final val = int.tryParse(parts[1].trim()) ?? 0;
          decoded[key] = val;
        }
      }
      return decoded;
    } catch (_) {
      return {};
    }
  }

  /// Returns the top sector key by interest score.
  @ignore
  String? get topSector {
    final scores = sectorInterestScores;
    if (scores.isEmpty) return null;
    return scores.entries.reduce((a, b) => a.value > b.value ? a : b).key;
  }
}
