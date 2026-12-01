import 'package:buffd_flutter/core/design_system/theme/app_theme.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final tokens in AppTokens.values) {
    group(tokens.name, () {
      final theme = buildAppTheme(tokens);

      test('carries the tokens as a theme extension', () {
        expect(theme.extension<AppTokens>(), tokens);
      });

      test('maps brightness, canvas and primary from the tokens', () {
        expect(theme.brightness, tokens.brightness);
        expect(theme.scaffoldBackgroundColor, tokens.colorBgCanvas);
        expect(theme.colorScheme.primary, tokens.colorPrimaryDefault);
        expect(theme.colorScheme.onSurface, tokens.colorTextPrimary);
      });

      test('uses the theme fonts for titles and text', () {
        expect(
          theme.textTheme.headlineLarge?.fontFamily,
          tokens.fontFamilyDisplay,
        );
        expect(theme.textTheme.bodyMedium?.fontFamily, tokens.fontFamilyBody);
      });
    });
  }
}
