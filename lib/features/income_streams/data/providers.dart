// lib/features/income_streams/data/providers.dart
//
// ─── Feature-First Clean Architecture ───────────────────────────────────────
// Feature : income_streams
// Layer   : Data → Providers (Platform Router)
//
// Zero-code conditional export. Selects the correct provider file at compile
// time — prevents dart2js from ever seeing Isar's 64-bit schema hashes.
//
//   dart.library.html == true  → Flutter Web  → providers_web.dart
//   dart.library.html == false → Native        → providers_native.dart
// ────────────────────────────────────────────────────────────────────────────

export 'providers_native.dart' if (dart.library.html) 'providers_web.dart';
