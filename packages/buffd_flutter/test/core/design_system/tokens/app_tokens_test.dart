import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('exposes one dark and one light theme', () {
    expect(AppTokens.gamer.brightness, Brightness.dark);
    expect(AppTokens.cozy.brightness, Brightness.light);
    expect(AppTokens.values, [AppTokens.gamer, AppTokens.cozy]);
  });

  test('keeps the theme fonts and weights from the Figma variables', () {
    final gamerTitle = AppTypography.typographyHeadingH1(AppTokens.gamer);
    final cozyTitle = AppTypography.typographyHeadingH1(AppTokens.cozy);

    expect(gamerTitle.fontFamily, 'Chakra Petch');
    expect(gamerTitle.fontWeight, FontWeight.w700);
    expect(cozyTitle.fontFamily, 'Fredoka');
    expect(cozyTitle.fontWeight, FontWeight.w600);
    expect(gamerTitle.height, 32 / 24);
  });

  test('interpolates colors between themes', () {
    final middle = AppTokens.gamer.lerp(AppTokens.cozy, 1);

    expect(middle.colorBgCanvas, AppTokens.cozy.colorBgCanvas);
    expect(middle.radiusMd, AppTokens.cozy.radiusMd);
    expect(AppTokens.gamer.lerp(null, 0.5), AppTokens.gamer);
  });

  test('copies with a single token changed', () {
    final copy = AppTokens.gamer.copyWith(radiusMd: 2);

    expect(copy.radiusMd, 2);
    expect(copy.colorBgCanvas, AppTokens.gamer.colorBgCanvas);
  });

  test('shares spacing across themes', () {
    expect(AppSpacing.spacingLg, 16);
  });

  testWidgets('reads the tokens from the context', (tester) async {
    late AppTokens tokens;
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(extensions: const [AppTokens.cozy]),
        home: Builder(
          builder: (context) {
            tokens = context.tokens;
            return const SizedBox.shrink();
          },
        ),
      ),
    );

    expect(tokens, AppTokens.cozy);
  });
}
