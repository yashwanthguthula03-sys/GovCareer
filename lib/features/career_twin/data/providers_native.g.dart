// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'providers_native.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$isarHash() => r'13d38d19b08028a198801cfbf9c034cfb7e79dc8';

/// Opens and caches the application's single [Isar] instance.
///
/// `keepAlive: true` — Isar remains open for the full ProviderScope lifetime.
/// `Isar.open` is idempotent; if an instance named 'careeros_db' is already
/// open, Isar returns the existing handle without re-opening the file.
///
/// Copied from [isar].
@ProviderFor(isar)
final isarProvider = FutureProvider<Isar>.internal(
  isar,
  name: r'isarProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$isarHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef IsarRef = FutureProviderRef<Isar>;
String _$careerTwinRepositoryHash() =>
    r'cc2798540809f4b9ad7c48ca74ec3512ce477b29';

/// Provides the Isar-backed [CareerTwinRepository] on native platforms.
///
/// Awaits [isarProvider] (instant after the first call) then constructs the
/// [CareerTwinRepositoryImpl] with the open Isar instance.
/// The return type is the abstract interface — Dependency Inversion satisfied.
///
/// Copied from [careerTwinRepository].
@ProviderFor(careerTwinRepository)
final careerTwinRepositoryProvider =
    FutureProvider<CareerTwinRepository>.internal(
  careerTwinRepository,
  name: r'careerTwinRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$careerTwinRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef CareerTwinRepositoryRef = FutureProviderRef<CareerTwinRepository>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
