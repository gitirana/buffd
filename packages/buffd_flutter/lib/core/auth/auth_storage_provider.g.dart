// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_storage_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(authSuccessStorage)
final authSuccessStorageProvider = AuthSuccessStorageProvider._();

final class AuthSuccessStorageProvider
    extends
        $FunctionalProvider<
          ClientAuthSuccessStorage,
          ClientAuthSuccessStorage,
          ClientAuthSuccessStorage
        >
    with $Provider<ClientAuthSuccessStorage> {
  AuthSuccessStorageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authSuccessStorageProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authSuccessStorageHash();

  @$internal
  @override
  $ProviderElement<ClientAuthSuccessStorage> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ClientAuthSuccessStorage create(Ref ref) {
    return authSuccessStorage(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ClientAuthSuccessStorage value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ClientAuthSuccessStorage>(value),
    );
  }
}

String _$authSuccessStorageHash() =>
    r'8efe5c1beb5d1b32a7fd221d228da76772f875f6';
