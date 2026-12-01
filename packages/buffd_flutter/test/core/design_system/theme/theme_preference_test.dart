import 'dart:ui';

import 'package:buffd_flutter/core/design_system/theme/theme_preference.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/storage/shared_preferences_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<ProviderContainer> _container([
  Map<String, Object> stored = const {},
]) async {
  SharedPreferences.setMockInitialValues(stored);
  final preferences = await SharedPreferences.getInstance();
  final container = ProviderContainer(
    overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('has the values system, gamer and cozy', () {
    expect(ThemePreference.values, [
      ThemePreference.system,
      ThemePreference.gamer,
      ThemePreference.cozy,
    ]);
    expect(themePreferenceKey, 'theme_preference');
  });

  group('effective theme', () {
    test('follows a dark system with Gamer and a light one with Cozy', () {
      expect(
        ThemePreference.system.resolve(Brightness.dark),
        AppTokens.gamer,
      );
      expect(
        ThemePreference.system.resolve(Brightness.light),
        AppTokens.cozy,
      );
    });

    test('ignores the system when a theme was chosen', () {
      expect(ThemePreference.gamer.resolve(Brightness.light), AppTokens.gamer);
      expect(ThemePreference.cozy.resolve(Brightness.dark), AppTokens.cozy);
    });
  });

  group('controller', () {
    test('starts with system when nothing was saved', () async {
      final container = await _container();

      expect(
        container.read(themePreferenceControllerProvider),
        ThemePreference.system,
      );
    });

    test('starts with the saved preference', () async {
      final container = await _container({themePreferenceKey: 'cozy'});

      expect(
        container.read(themePreferenceControllerProvider),
        ThemePreference.cozy,
      );
    });

    test('falls back to system on an unknown saved value', () async {
      final container = await _container({themePreferenceKey: 'neon'});

      expect(
        container.read(themePreferenceControllerProvider),
        ThemePreference.system,
      );
    });

    test('toggles to the opposite of the effective theme', () async {
      final container = await _container();
      final controller = container.read(
        themePreferenceControllerProvider.notifier,
      );

      await controller.toggle(Brightness.dark);
      expect(
        container.read(themePreferenceControllerProvider),
        ThemePreference.cozy,
      );

      await controller.toggle(Brightness.dark);
      expect(
        container.read(themePreferenceControllerProvider),
        ThemePreference.gamer,
      );
    });

    test('saves the toggled preference for the next launch', () async {
      final container = await _container();
      await container
          .read(themePreferenceControllerProvider.notifier)
          .toggle(Brightness.light);

      final preferences = await SharedPreferences.getInstance();
      final relaunched = ProviderContainer(
        overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
      );
      addTearDown(relaunched.dispose);

      expect(preferences.getString(themePreferenceKey), 'gamer');
      expect(
        relaunched.read(themePreferenceControllerProvider),
        ThemePreference.gamer,
      );
    });
  });
}
