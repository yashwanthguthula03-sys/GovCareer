// lib/features/income_streams/data/repositories/income_stream_repository_interface.dart
//
// ─── Feature-First Clean Architecture ───────────────────────────────────────
// Feature : income_streams
// Layer   : Data → Repositories → Interface
//
// PURE DART — zero Isar, zero model imports.
// Safe to compile on ALL platforms including Flutter Web (dart2js).
// ────────────────────────────────────────────────────────────────────────────

import 'package:careeros_mobile/features/income_streams/domain/entities/income_stream_entity.dart';

/// Contract for any income stream persistence mechanism.
///
/// Implementations:
///   • [IncomeStreamRepositoryImpl] — Isar-backed (native platforms only)
///   • [_InMemoryIncomeStreamRepository] — session-scoped stub (Flutter Web)
abstract class IncomeStreamRepository {
  /// Returns all persisted income streams ordered by insertion order.
  Future<List<IncomeStreamEntity>> getAllStreams();

  /// Persists [entity], replacing any existing record with the same [id].
  Future<void> saveStream(IncomeStreamEntity entity);

  /// Bulk-inserts [entities] in a single transaction.
  /// Used exclusively for the first-launch seed operation.
  Future<void> saveAllStreams(List<IncomeStreamEntity> entities);

  /// Flips [isActive] for the stream identified by [id].
  Future<void> toggleStream(String id);

  /// Returns `true` if the database has no income stream records.
  /// Used by the notifier to decide whether seeding is required.
  Future<bool> isEmpty();
}
