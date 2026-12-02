// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(healthRepository)
final healthRepositoryProvider = HealthRepositoryProvider._();

final class HealthRepositoryProvider
    extends
        $FunctionalProvider<
          HealthRepository,
          HealthRepository,
          HealthRepository
        >
    with $Provider<HealthRepository> {
  HealthRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'healthRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$healthRepositoryHash();

  @$internal
  @override
  $ProviderElement<HealthRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  HealthRepository create(Ref ref) {
    return healthRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HealthRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HealthRepository>(value),
    );
  }
}

String _$healthRepositoryHash() => r'eaaddc8c6b2458cc1db55eb45a96645f7b8553f5';

@ProviderFor(checkServerHealth)
final checkServerHealthProvider = CheckServerHealthProvider._();

final class CheckServerHealthProvider
    extends
        $FunctionalProvider<
          CheckServerHealth,
          CheckServerHealth,
          CheckServerHealth
        >
    with $Provider<CheckServerHealth> {
  CheckServerHealthProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'checkServerHealthProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$checkServerHealthHash();

  @$internal
  @override
  $ProviderElement<CheckServerHealth> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CheckServerHealth create(Ref ref) {
    return checkServerHealth(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CheckServerHealth value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CheckServerHealth>(value),
    );
  }
}

String _$checkServerHealthHash() => r'9997f2ac272aba810a692d95eb35cb53c5ca72c7';

@ProviderFor(ServerHealthController)
final serverHealthControllerProvider = ServerHealthControllerProvider._();

final class ServerHealthControllerProvider
    extends $NotifierProvider<ServerHealthController, ServerHealth> {
  ServerHealthControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'serverHealthControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$serverHealthControllerHash();

  @$internal
  @override
  ServerHealthController create() => ServerHealthController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ServerHealth value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ServerHealth>(value),
    );
  }
}

String _$serverHealthControllerHash() =>
    r'112847958a8657c975304a38a0f2ca3c4f885420';

abstract class _$ServerHealthController extends $Notifier<ServerHealth> {
  ServerHealth build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ServerHealth, ServerHealth>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ServerHealth, ServerHealth>,
              ServerHealth,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
