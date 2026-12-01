import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:material_ui/material_ui.dart';

ThemeData buildAppTheme(AppTokens tokens) => ThemeData(
  brightness: tokens.brightness,
  colorScheme: _colorScheme(tokens),
  scaffoldBackgroundColor: tokens.colorBgCanvas,
  fontFamily: tokens.fontFamilyBody,
  textTheme: _textTheme(tokens),
  extensions: [tokens],
);

ColorScheme _colorScheme(AppTokens tokens) => ColorScheme(
  brightness: tokens.brightness,
  primary: tokens.colorPrimaryDefault,
  onPrimary: tokens.colorPrimaryOn,
  primaryContainer: tokens.colorPrimarySubtle,
  onPrimaryContainer: tokens.colorPrimaryText,
  secondary: tokens.colorSecondaryDefault,
  onSecondary: tokens.colorSecondaryOn,
  tertiary: tokens.colorAccentDefault,
  onTertiary: tokens.colorAccentOn,
  error: tokens.colorStatusDanger,
  onError: tokens.colorStatusOnDanger,
  surface: tokens.colorBgSurface,
  onSurface: tokens.colorTextPrimary,
  surfaceContainerHighest: tokens.colorBgSurfaceAlt,
  onSurfaceVariant: tokens.colorTextSecondary,
  outline: tokens.colorBorderStrong,
  outlineVariant: tokens.colorBorderDefault,
);

TextTheme _textTheme(AppTokens tokens) => TextTheme(
  displaySmall: AppTypography.typographyDisplay(tokens),
  headlineLarge: AppTypography.typographyHeadingH1(tokens),
  headlineMedium: AppTypography.typographyHeadingH2(tokens),
  headlineSmall: AppTypography.typographyHeadingH3(tokens),
  bodyLarge: AppTypography.typographyBodyLarge(tokens),
  bodyMedium: AppTypography.typographyBodyDefault(tokens),
  bodySmall: AppTypography.typographyCaption(tokens),
  labelLarge: AppTypography.typographyBodyStrong(tokens),
  labelMedium: AppTypography.typographyLabel(tokens),
);
