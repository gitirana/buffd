// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_session_manager_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(authSessionManager)
final authSessionManagerProvider = AuthSessionManagerProvider._();

final class AuthSessionManagerProvider
    extends
        $FunctionalProvider<
          FlutterAuthSessionManager,
          FlutterAuthSessionManager,
          FlutterAuthSessionManager
        >
    with $Provider<FlutterAuthSessionManager> {
  AuthSessionManagerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authSessionManagerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authSessionManagerHash();

  @$internal
  @override
  $ProviderElement<FlutterAuthSessionManager> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  FlutterAuthSessionManager create(Ref ref) {
    return authSessionManager(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FlutterAuthSessionManager value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FlutterAuthSessionManager>(value),
    );
  }
}

String _$authSessionManagerHash() =>
    r'd2d001fd204b545ae23dc0134d28a71bd2344c53';

@ProviderFor(sessionRestored)
final sessionRestoredProvider = SessionRestoredProvider._();

final class SessionRestoredProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  SessionRestoredProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionRestoredProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionRestoredHash();

  @$internal
  @override
  $FutureProviderElement<void> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<void> create(Ref ref) {
    return sessionRestored(ref);
  }
}

String _$sessionRestoredHash() => r'5dbf9eb7566a4930f468d42fc54683527beea627';
