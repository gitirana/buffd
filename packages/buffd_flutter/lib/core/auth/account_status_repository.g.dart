// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_status_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(accountStatusRepository)
final accountStatusRepositoryProvider = AccountStatusRepositoryProvider._();

final class AccountStatusRepositoryProvider
    extends
        $FunctionalProvider<
          AccountStatusRepository,
          AccountStatusRepository,
          AccountStatusRepository
        >
    with $Provider<AccountStatusRepository> {
  AccountStatusRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'accountStatusRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$accountStatusRepositoryHash();

  @$internal
  @override
  $ProviderElement<AccountStatusRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AccountStatusRepository create(Ref ref) {
    return accountStatusRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AccountStatusRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AccountStatusRepository>(value),
    );
  }
}

String _$accountStatusRepositoryHash() =>
    r'3f2ac8ee62d095ad84a29a1d226306062d04b111';
