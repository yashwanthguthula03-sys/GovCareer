// lib/features/income_streams/data/providers_web.dart
//
// ─── Feature-First Clean Architecture ───────────────────────────────────────
// Feature : income_streams
// Layer   : Data → Providers (WEB STUB)
//
// Compiled ONLY on Flutter Web. Provides the identical provider surface as
// providers_native.dart but with zero Isar dependencies, preventing dart2js
// from seeing the 64-bit schema hashes in income_stream_model.g.dart.
//
// State is session-scoped (in-memory). On first access, isEmpty() returns
// true, causing the notifier to seed all 12 streams into this repository.
// Data is lost on page refresh — acceptable for web demo / dev.
// ────────────────────────────────────────────────────────────────────────────

import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:careeros_mobile/features/income_streams/data/repositories/income_stream_repository_interface.dart';
import 'package:careeros_mobile/features/income_streams/domain/entities/income_stream_entity.dart';

part 'providers_web.g.dart';

// ─── Provider ─────────────────────────────────────────────────────────────────

@Riverpod(keepAlive: true)
Future<IncomeStreamRepository> incomeStreamRepository(
  IncomeStreamRepositoryRef ref,
) async {
  return _InMemoryIncomeStreamRepository();
}

// ─── In-memory implementation ─────────────────────────────────────────────────

class _InMemoryIncomeStreamRepository implements IncomeStreamRepository {
  final List<IncomeStreamEntity> _store = [];

  @override
  Future<List<IncomeStreamEntity>> getAllStreams() async =>
      List.unmodifiable(_store);

  @override
  Future<void> saveStream(IncomeStreamEntity entity) async {
    final idx = _store.indexWhere((s) => s.id == entity.id);
    if (idx >= 0) {
      _store[idx] = entity;
    } else {
      _store.add(entity);
    }
  }

  @override
  Future<void> saveAllStreams(List<IncomeStreamEntity> entities) async {
    _store
      ..clear()
      ..addAll(entities);
  }

  @override
  Future<void> toggleStream(String id) async {
    final idx = _store.indexWhere((s) => s.id == id);
    if (idx < 0) return;
    _store[idx] = _store[idx].copyWith(isActive: !_store[idx].isActive);
  }

  @override
  Future<bool> isEmpty() async => _store.isEmpty;
}
