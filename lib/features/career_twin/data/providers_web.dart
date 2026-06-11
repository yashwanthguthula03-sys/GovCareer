// lib/features/career_twin/data/providers_web.dart
//
// ─── Feature-First Clean Architecture ───────────────────────────────────────
// Feature : career_twin
// Layer   : Data → Providers (WEB STUB)
//
// This file is compiled ONLY on Flutter Web (selected by the conditional
// export in providers.dart). It provides the same provider surface as
// providers_native.dart but with zero Isar dependencies.
//
// ### Why a separate file?
// Isar's generated .g.dart files contain 64-bit integer literals for schema
// hashes that dart2js cannot represent exactly in JavaScript. The only way
// to exclude them from a web build is to ensure they are never in the
// transitive import graph of any web-compiled file.
//
// ### In-memory behaviour
// _InMemoryCareerTwinRepository stores one CareerTwinEntity per session.
// Data is lost on page refresh — acceptable for web dev / demo.
// On the first call to getTwin(), it returns null, causing the notifier's
// build() to seed and persist the default entity (stored in-memory).
//
// Code generation:
//   Run `dart run build_runner build --delete-conflicting-outputs` to
//   regenerate providers_web.g.dart.
// ────────────────────────────────────────────────────────────────────────────

import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:careeros_mobile/features/career_twin/data/repositories/career_twin_repository_interface.dart';
import 'package:careeros_mobile/features/career_twin/domain/entities/career_twin_entity.dart';

part 'providers_web.g.dart';

// ─── careerTwinRepositoryProvider (web stub) ─────────────────────────────────

/// Provides an in-memory [CareerTwinRepository] on Flutter Web.
///
/// Named identically to the native counterpart in providers_native.dart.
/// The presentation layer (notifier) uses this provider transparently through
/// the conditional export in providers.dart.
@Riverpod(keepAlive: true)
Future<CareerTwinRepository> careerTwinRepository(
  CareerTwinRepositoryRef ref,
) async {
  return _InMemoryCareerTwinRepository();
}

// ─── isarProvider (web stub) ─────────────────────────────────────────────────
// dart2js compiles this out safely, returning null.
@Riverpod(keepAlive: true)
Future<dynamic> isar(
  IsarRef ref,
) async {
  return null; // Isar is not supported purely in-memory on Web without flutter_libs
}

// ─── In-memory implementation ─────────────────────────────────────────────

/// Session-scoped in-memory [CareerTwinRepository] for Flutter Web.
///
/// Stores at most one [CareerTwinEntity] per app session.
/// All operations complete synchronously wrapped in Future for interface compat.
class _InMemoryCareerTwinRepository implements CareerTwinRepository {
  CareerTwinEntity? _stored;

  @override
  Future<void> saveTwin(CareerTwinEntity entity) async {
    _stored = entity;
  }

  @override
  Future<CareerTwinEntity?> getTwin(String userId) async => _stored;

  @override
  Future<void> updateCareerScore(String userId, int pointsToAdd) async {
    if (_stored == null) return;
    final newScore = (_stored!.careerScore + pointsToAdd).clamp(0, 100);
    _stored = _stored!.copyWith(careerScore: newScore);
  }
}
