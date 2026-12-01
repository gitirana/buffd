import 'dart:ui';

import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/storage/shared_preferences_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'theme_preference.g.dart';

const themePreferenceKey = 'theme_preference';

enum ThemePreference {
  system,
  gamer,
  cozy;

  static ThemePreference fromStorage(String? value) =>
      values.asNameMap()[value] ?? system;

  AppTokens resolve(Brightness platformBrightness) => switch (this) {
    system =>
      platformBrightness == Brightness.dark ? AppTokens.gamer : AppTokens.cozy,
    gamer => AppTokens.gamer,
    cozy => AppTokens.cozy,
  };

  ThemePreference toggled(Brightness platformBrightness) =>
      resolve(platformBrightness) == AppTokens.gamer ? cozy : gamer;
}

@Riverpod(keepAlive: true)
class ThemePreferenceController extends _$ThemePreferenceController {
  @override
  ThemePreference build() => ThemePreference.fromStorage(
    ref.watch(sharedPreferencesProvider).getString(themePreferenceKey),
  );

  Future<void> toggle(Brightness platformBrightness) async {
    final next = state.toggled(platformBrightness);
    state = next;
    await ref
        .read(sharedPreferencesProvider)
        .setString(themePreferenceKey, next.name);
  }
}
