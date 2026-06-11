// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'providers_native.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$incomeStreamIsarHash() => r'fc3335fe214c97594df37c171577dde523a2c8c9';

/// Opens and caches the income_streams Isar database instance.
///
/// Uses a dedicated DB file (`income_streams_db`) — distinct from the
/// career_twin feature's `careeros_db`. Isar's `open` is idempotent; if the
/// named instance is already open it returns the existing handle.
///
/// Copied from [incomeStreamIsar].
@ProviderFor(incomeStreamIsar)
final incomeStreamIsarProvider = FutureProvider<Isar>.internal(
  incomeStreamIsar,
  name: r'incomeStreamIsarProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$incomeStreamIsarHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef IncomeStreamIsarRef = FutureProviderRef<Isar>;
String _$incomeStreamRepositoryHash() =>
    r'067b990b40c503462272be6c1692333fab04c3d5';

/// See also [incomeStreamRepository].
@ProviderFor(incomeStreamRepository)
final incomeStreamRepositoryProvider =
    FutureProvider<IncomeStreamRepository>.internal(
  incomeStreamRepository,
  name: r'incomeStreamRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$incomeStreamRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef IncomeStreamRepositoryRef = FutureProviderRef<IncomeStreamRepository>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
