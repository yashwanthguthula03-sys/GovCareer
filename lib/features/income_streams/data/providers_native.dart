// lib/features/income_streams/data/providers_native.dart
//
// ─── Feature-First Clean Architecture ───────────────────────────────────────
// Feature : income_streams
// Layer   : Data → Providers (NATIVE — iOS / Android / macOS / Windows / Linux)
//
// Compiled ONLY on native targets. Wires Isar and IncomeStreamRepositoryImpl
// into the Riverpod dependency graph.
//
// ### Separate DB instance
// Opens Isar with name 'income_streams_db' — isolated from the career_twin
// feature's 'careeros_db'. Each feature module owns its own storage file.
//
// Code generation:
//   Run `dart run build_runner build --delete-conflicting-outputs`
//   to regenerate providers_native.g.dart.
// ────────────────────────────────────────────────────────────────────────────

import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:careeros_mobile/features/income_streams/data/models/income_stream_model.dart';
import 'package:careeros_mobile/features/income_streams/data/repositories/income_stream_repository.dart';
import 'package:careeros_mobile/features/income_streams/data/repositories/income_stream_repository_interface.dart';

part 'providers_native.g.dart';

// ─── Isar Provider (income_streams feature) ────────────────────────────────

/// Opens and caches the income_streams Isar database instance.
///
/// Uses a dedicated DB file (`income_streams_db`) — distinct from the
/// career_twin feature's `careeros_db`. Isar's `open` is idempotent; if the
/// named instance is already open it returns the existing handle.
@Riverpod(keepAlive: true)
Future<Isar> incomeStreamIsar(IncomeStreamIsarRef ref) async {
  final dir = await getApplicationDocumentsDirectory();
  return Isar.open(
    [IncomeStreamModelSchema],
    directory: dir.path,
    name: 'income_streams_db',
  );
}

// ─── Repository Provider ──────────────────────────────────────────────────

@Riverpod(keepAlive: true)
Future<IncomeStreamRepository> incomeStreamRepository(
  IncomeStreamRepositoryRef ref,
) async {
  final Isar isar = await ref.watch(incomeStreamIsarProvider.future);
  return IncomeStreamRepositoryImpl(isar);
}
