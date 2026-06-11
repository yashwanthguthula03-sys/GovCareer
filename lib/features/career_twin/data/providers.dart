// lib/features/career_twin/data/providers.dart
//
// ─── Feature-First Clean Architecture ───────────────────────────────────────
// Feature : career_twin
// Layer   : Data → Providers (Platform Router)
//
// This file contains NO provider code. It is a single conditional export
// that selects the correct provider implementation at COMPILE TIME:
//
//   dart.library.html available  →  Flutter Web (Chrome)
//     exports: providers_web.dart  (in-memory, zero Isar imports)
//
//   dart.library.html unavailable → Native (iOS / Android / macOS / ...)
//     exports: providers_native.dart (Isar-backed, full persistence)
//
// ### Why this works
// Dart's conditional export is resolved at compile time, not runtime.
// When dart2js compiles the web build, it only processes providers_web.dart
// and its transitive dependencies — career_twin_model.dart and its
// generated part file career_twin_model.g.dart are NEVER imported, so the
// 64-bit integer schema hash that dart2js cannot represent is never seen.
//
// ### Usage
// All code in the presentation layer imports THIS file:
//   import 'package:careeros_mobile/features/career_twin/data/providers.dart';
//
// They get careerTwinRepositoryProvider regardless of platform.
// ────────────────────────────────────────────────────────────────────────────

// dart.library.html is true on all Flutter Web targets; false on native.
export 'providers_native.dart' if (dart.library.html) 'providers_web.dart';
