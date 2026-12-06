import 'package:buffd_flutter/app/app.dart';
import 'package:buffd_flutter/app/router.dart';
import 'package:buffd_flutter/app/routes.dart';
import 'package:buffd_flutter/core/auth/auth.dart';
import 'package:buffd_flutter/core/design_system/components/app_navigation.dart';
import 'package:buffd_flutter/core/design_system/patterns/empty_state.dart';
import 'package:buffd_flutter/core/storage/shared_preferences_provider.dart';
import 'package:buffd_flutter/features/health/health.dart';
import 'package:buffd_flutter/features/home/home.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:serverpod_auth_core_flutter/serverpod_auth_core_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MemoryAuthStorage implements ClientAuthSuccessStorage {
  AuthSuccess? value;

  @override
  Future<AuthSuccess?> get() async => value;

  @override
  Future<void> set(AuthSuccess? data) async => value = data;
}

class FakeAccountStatus implements AccountStatusRepository {
  FakeAccountStatus({this.pendingTerms = false, this.profile = true});

  final bool pendingTerms;
  final bool profile;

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

Future<ProviderContainer> openApp(
  WidgetTester tester, {
  required FakeAccountStatus status,
  bool withSession = true,
}) async {
  SharedPreferences.setMockInitialValues({});
  final preferences = await SharedPreferences.getInstance();
  final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(preferences),
      authSuccessStorageProvider.overrideWithValue(MemoryAuthStorage()),
      accountStatusRepositoryProvider.overrideWithValue(status),
    ],
  );
  addTearDown(container.dispose);
  await tester.pumpWidget(
    UncontrolledProviderScope(container: container, child: const BuffdApp()),
  );
  await tester.pumpAndSettle();
  if (withSession) {
    await container
        .read(authSessionManagerProvider)
        .updateSignedInUser(signedIn);
    await tester.pumpAndSettle();
  }
  return container;
}

String locationOf(ProviderContainer container) =>
    container.read(routerProvider).routerDelegate.currentConfiguration.uri.path;

void main() {
  group('redirectFor', () {
    test('keeps protected routes on the start page while loading', () {
      expect(redirectFor(null, homePath), startPath);
      expect(redirectFor(null, startPath), isNull);
    });

    test('lets the server status open without a session', () {
      expect(redirectFor(AuthStatus.signedOut, healthPath), isNull);
      expect(redirectFor(null, healthPath), isNull);
    });

    test('sends a signed out visitor to the welcome page', () {
      expect(redirectFor(AuthStatus.signedOut, homePath), welcomePath);
      expect(redirectFor(AuthStatus.signedOut, welcomePath), isNull);
    });

    test('sends a pending acceptance to the new terms page', () {
      expect(redirectFor(AuthStatus.termsPending, homePath), termsPath);
      expect(redirectFor(AuthStatus.termsPending, setupPath), termsPath);
      expect(redirectFor(AuthStatus.termsPending, termsPath), isNull);
    });

    test('sends a missing profile to the initial setup', () {
      expect(redirectFor(AuthStatus.profileMissing, homePath), setupPath);
      expect(redirectFor(AuthStatus.profileMissing, setupPath), isNull);
    });

    test('sends a ready account from the entry pages to home', () {
      for (final entry in [startPath, welcomePath, termsPath, setupPath]) {
        expect(redirectFor(AuthStatus.ready, entry), homePath);
      }
      expect(redirectFor(AuthStatus.ready, homePath), isNull);
    });
  });

  testWidgets('opens the welcome page without a session', (tester) async {
    final container = await openApp(
      tester,
      status: FakeAccountStatus(),
      withSession: false,
    );

    expect(locationOf(container), welcomePath);
  });

  testWidgets('opens the new terms page with a pending acceptance', (
    tester,
  ) async {
    final container = await openApp(
      tester,
      status: FakeAccountStatus(pendingTerms: true),
    );

    expect(locationOf(container), termsPath);
  });

  testWidgets('opens the initial setup without a profile', (tester) async {
    final container = await openApp(
      tester,
      status: FakeAccountStatus(profile: false),
    );

    expect(locationOf(container), setupPath);
  });

  testWidgets('opens home in the shell with the empty state when ready', (
    tester,
  ) async {
    final container = await openApp(tester, status: FakeAccountStatus());

    expect(locationOf(container), homePath);
    expect(find.byType(AppBottomNavigation), findsOneWidget);
    expect(find.byType(EmptyState), findsOneWidget);
  });

  testWidgets('returns to the welcome page after signing out', (tester) async {
    final container = await openApp(tester, status: FakeAccountStatus());

    await container.read(authSessionManagerProvider).updateSignedInUser(null);
    await tester.pumpAndSettle();

    expect(locationOf(container), welcomePath);
  });
}
