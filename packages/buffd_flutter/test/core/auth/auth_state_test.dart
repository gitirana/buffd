import 'package:buffd_flutter/core/auth/auth.dart';
import 'package:buffd_flutter/core/network/api_client_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:serverpod_auth_core_flutter/serverpod_auth_core_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

class MemoryAuthStorage implements ClientAuthSuccessStorage {
  AuthSuccess? value;

  @override
  Future<AuthSuccess?> get() async => value;

  @override
  Future<void> set(AuthSuccess? data) async => value = data;
}

class FakeAccountStatus implements AccountStatusRepository {
  FakeAccountStatus({this.pendingTerms = false, this.profile = true});

  bool pendingTerms;
  bool profile;

  @override
  Future<bool> hasPendingTerms() async => pendingTerms;

  @override
  Future<bool> hasProfile() async => profile;
}

final signedIn = AuthSuccess(
  authStrategy: 'session',
  token: 'token',
  authUserId: UuidValue.fromString('5f1c1b56-7d3a-4f7e-9b1e-2a6c0d4e8f10'),
  scopeNames: {},
);

ProviderContainer containerWith(FakeAccountStatus status) {
  final container = ProviderContainer(
    overrides: [
      authSuccessStorageProvider.overrideWithValue(MemoryAuthStorage()),
      accountStatusRepositoryProvider.overrideWithValue(status),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

Future<AuthStatus> signInAndRead(ProviderContainer container) async {
  await container.read(authStateProvider.future);
  await container.read(authSessionManagerProvider).updateSignedInUser(signedIn);
  return container.read(authStateProvider.future);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('is signed out when there is no session', () async {
    final container = containerWith(FakeAccountStatus());

    expect(await container.read(authStateProvider.future), AuthStatus.signedOut);
  });

  test('asks for the new terms acceptance before anything else', () async {
    final container = containerWith(
      FakeAccountStatus(pendingTerms: true, profile: false),
    );

    expect(await signInAndRead(container), AuthStatus.termsPending);
  });

  test('asks for the initial setup when there is no profile', () async {
    final container = containerWith(FakeAccountStatus(profile: false));

    expect(await signInAndRead(container), AuthStatus.profileMissing);
  });

  test('is ready with terms accepted and a profile', () async {
    final container = containerWith(FakeAccountStatus());

    expect(await signInAndRead(container), AuthStatus.ready);
  });

  test('goes back to signed out after signing out', () async {
    final container = containerWith(FakeAccountStatus());
    await signInAndRead(container);

    await container.read(authSessionManagerProvider).updateSignedInUser(null);

    expect(await container.read(authStateProvider.future), AuthStatus.signedOut);
  });

  test('uses the session manager of the api client', () {
    final container = containerWith(FakeAccountStatus());

    expect(
      identical(
        container.read(authSessionManagerProvider),
        container.read(apiClientProvider).auth,
      ),
      isTrue,
    );
  });
}
