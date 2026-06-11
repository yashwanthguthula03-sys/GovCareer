// lib/features/career_twin/data/providers_native.dart
//
// ─── Feature-First Clean Architecture ───────────────────────────────────────
// Feature : career_twin
// Layer   : Data → Providers (NATIVE — iOS / Android / macOS / Windows / Linux)
//
// This file is compiled ONLY on native targets (selected by the conditional
// export in providers.dart). It wires Isar and the full repository
// implementation into the Riverpod dependency graph.
//
// Not compiled on Flutter Web — preventing dart2js from seeing the Isar
// 64-bit integer schema hashes in career_twin_model.g.dart.
//
// Code generation:
//   Run `dart run build_runner build --delete-conflicting-outputs` to
//   regenerate providers_native.g.dart.
// ────────────────────────────────────────────────────────────────────────────

import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:careeros_mobile/features/career_twin/data/models/career_twin_model.dart';
import 'package:careeros_mobile/features/career_twin/data/models/chat_message_model.dart';
import 'package:careeros_mobile/features/career_twin/data/repositories/career_twin_repository.dart';
import 'package:careeros_mobile/features/career_twin/data/repositories/career_twin_repository_interface.dart';

part 'providers_native.g.dart';

// ─── Isar Provider ────────────────────────────────────────────────────────────

/// Opens and caches the application's single [Isar] instance.
///
/// `keepAlive: true` — Isar remains open for the full ProviderScope lifetime.
/// `Isar.open` is idempotent; if an instance named 'careeros_db' is already
/// open, Isar returns the existing handle without re-opening the file.
@Riverpod(keepAlive: true)
Future<Isar> isar(IsarRef ref) async {
  final dir = await getApplicationDocumentsDirectory();
  return Isar.open(
    [CareerTwinModelSchema, ChatMessageModelSchema],
    directory: dir.path,
    name: 'careeros_db',
  );
}

// ─── CareerTwinRepository Provider ───────────────────────────────────────────

/// Provides the Isar-backed [CareerTwinRepository] on native platforms.
///
/// Awaits [isarProvider] (instant after the first call) then constructs the
/// [CareerTwinRepositoryImpl] with the open Isar instance.
/// The return type is the abstract interface — Dependency Inversion satisfied.
@Riverpod(keepAlive: true)
Future<CareerTwinRepository> careerTwinRepository(
  CareerTwinRepositoryRef ref,
) async {
  final Isar isarInstance = await ref.watch(isarProvider.future);
  return CareerTwinRepositoryImpl(isarInstance);
}
