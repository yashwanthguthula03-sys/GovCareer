// lib/features/career_twin/data/repositories/career_twin_repository_interface.dart
//
// ─── Feature-First Clean Architecture ───────────────────────────────────────
// Feature : career_twin
// Layer   : Data → Repositories → Interface
//
// PURE DART — zero Isar, zero model imports.
// Safe to compile on ALL platforms including Flutter Web (dart2js).
//
// This file is the ONLY thing the presentation layer and the web stub
// repository need to import. The concrete CareerTwinRepositoryImpl that
// imports Isar lives in career_twin_repository.dart (native only).
// ────────────────────────────────────────────────────────────────────────────

import 'package:careeros_mobile/features/career_twin/domain/entities/career_twin_entity.dart';

/// Contract for any career twin persistence mechanism.
///
/// Implemented by:
///   • [CareerTwinRepositoryImpl]       — Isar-backed (native only)
///   • [_InMemoryCareerTwinRepository]  — in-memory stub (web only)
abstract class CareerTwinRepository {
  /// Persists [entity], replacing any existing record for the same userId.
  Future<void> saveTwin(CareerTwinEntity entity);

  /// Returns the career twin for [userId], or null on first launch.
  Future<CareerTwinEntity?> getTwin(String userId);

  /// Atomically increments score by [pointsToAdd], clamped to [0, 100].
  Future<void> updateCareerScore(String userId, int pointsToAdd);
}
