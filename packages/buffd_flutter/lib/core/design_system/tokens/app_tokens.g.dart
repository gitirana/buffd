import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

const String tokensVersion = '1.2.0';

@immutable
class AppTokens extends ThemeExtension<AppTokens> {
  const AppTokens({
    required this.name,
    required this.brightness,
    required this.radiusSm,
    required this.radiusMd,
    required this.radiusLg,
    required this.radiusFull,
    required this.colorBgCanvas,
    required this.colorBgSurface,
    required this.colorBgSurfaceAlt,
    required this.colorBorderDefault,
    required this.colorBorderStrong,
    required this.colorTextPrimary,
    required this.colorTextSecondary,
    required this.colorTextDisabled,
    required this.colorPrimaryDefault,
    required this.colorPrimaryHover,
    required this.colorPrimarySubtle,
    required this.colorPrimaryOn,
    required this.colorPrimaryText,
    required this.colorSecondaryDefault,
    required this.colorSecondaryOn,
    required this.colorAccentDefault,
    required this.colorAccentOn,
    required this.colorStatusSuccess,
    required this.colorStatusOnSuccess,
    required this.colorStatusSuccessText,
    required this.colorStatusDanger,
    required this.colorStatusOnDanger,
    required this.colorStatusDangerText,
    required this.colorStatusWarning,
    required this.colorStatusOnWarning,
    required this.colorGameXp,
    required this.colorGameStreak,
    required this.colorGameOn,
    required this.colorTintPrimaryBg,
    required this.colorTintPrimaryText,
    required this.colorTintSecondaryBg,
    required this.colorTintSecondaryText,
    required this.colorTintSuccessBg,
    required this.colorTintSuccessText,
    required this.colorTintXpBg,
    required this.colorTintXpText,
    required this.colorTintWarningBg,
    required this.colorTintWarningText,
    required this.colorTintDangerBg,
    required this.colorTintDangerText,
    required this.fontFamilyDisplay,
    required this.fontFamilyBody,
    required this.fontWeightDisplayBold,
    required this.fontWeightDisplaySemibold,
    required this.fontWeightBodyRegular,
    required this.fontWeightBodyMedium,
    required this.fontWeightBodySemibold,
  });

  static const AppTokens gamer = AppTokens(
    name: 'Gamer',
    brightness: Brightness.dark,
    radiusSm: 4,
    radiusMd: 8,
    radiusLg: 12,
    radiusFull: 999,
    colorBgCanvas: Color(0xFF0B0D14),
    colorBgSurface: Color(0xFF141824),
    colorBgSurfaceAlt: Color(0xFF1C2233),
    colorBorderDefault: Color(0xFF2A3147),
    colorBorderStrong: Color(0xFF3A4360),
    colorTextPrimary: Color(0xFFE8EAF2),
    colorTextSecondary: Color(0xFF8A91A8),
    colorTextDisabled: Color(0xFF4B5470),
    colorPrimaryDefault: Color(0xFF7452FF),
    colorPrimaryHover: Color(0xFF6A48F2),
    colorPrimarySubtle: Color(0xFF251A55),
    colorPrimaryOn: Color(0xFFFFFFFF),
    colorPrimaryText: Color(0xFFA58FFF),
    colorSecondaryDefault: Color(0xFF00E5FF),
    colorSecondaryOn: Color(0xFF0B0D14),
    colorAccentDefault: Color(0xFFFF3D81),
    colorAccentOn: Color(0xFF0B0D14),
    colorStatusSuccess: Color(0xFF3DFFA2),
    colorStatusOnSuccess: Color(0xFF0B0D14),
    colorStatusSuccessText: Color(0xFF3DFFA2),
    colorStatusDanger: Color(0xFFFF4D5E),
    colorStatusOnDanger: Color(0xFF0B0D14),
    colorStatusDangerText: Color(0xFFFF4D5E),
    colorStatusWarning: Color(0xFFFFC857),
    colorStatusOnWarning: Color(0xFF0B0D14),
    colorGameXp: Color(0xFFFFC857),
    colorGameStreak: Color(0xFFFF8A3D),
    colorGameOn: Color(0xFF0B0D14),
    colorTintPrimaryBg: Color(0xFF251A55),
    colorTintPrimaryText: Color(0xFFA58FFF),
    colorTintSecondaryBg: Color(0xFF093843),
    colorTintSecondaryText: Color(0xFF00E5FF),
    colorTintSuccessBg: Color(0xFF153D30),
    colorTintSuccessText: Color(0xFF3DFFA2),
    colorTintXpBg: Color(0xFF3C3221),
    colorTintXpText: Color(0xFFFFC857),
    colorTintWarningBg: Color(0xFF3C261C),
    colorTintWarningText: Color(0xFFFF8A3D),
    colorTintDangerBg: Color(0xFF3C1A23),
    colorTintDangerText: Color(0xFFFF4D5E),
    fontFamilyDisplay: 'Chakra Petch',
    fontFamilyBody: 'Inter',
    fontWeightDisplayBold: FontWeight.w700,
    fontWeightDisplaySemibold: FontWeight.w600,
    fontWeightBodyRegular: FontWeight.w400,
    fontWeightBodyMedium: FontWeight.w500,
    fontWeightBodySemibold: FontWeight.w600,
  );

  static const AppTokens cozy = AppTokens(
    name: 'Cozy',
    brightness: Brightness.light,
    radiusSm: 8,
    radiusMd: 16,
    radiusLg: 24,
    radiusFull: 999,
    colorBgCanvas: Color(0xFFFFF7F2),
    colorBgSurface: Color(0xFFFFFFFF),
    colorBgSurfaceAlt: Color(0xFFFBEFF4),
    colorBorderDefault: Color(0xFFF0DCE4),
    colorBorderStrong: Color(0xFFD9B8C7),
    colorTextPrimary: Color(0xFF4A3B4F),
    colorTextSecondary: Color(0xFF76647C),
    colorTextDisabled: Color(0xFFB9AABD),
    colorPrimaryDefault: Color(0xFFF4A6C6),
    colorPrimaryHover: Color(0xFFEE8DB5),
    colorPrimarySubtle: Color(0xFFFCE4EE),
    colorPrimaryOn: Color(0xFF4A2340),
    colorPrimaryText: Color(0xFFA93E70),
    colorSecondaryDefault: Color(0xFFC9B6F2),
    colorSecondaryOn: Color(0xFF4A2340),
    colorAccentDefault: Color(0xFFA8E6CF),
    colorAccentOn: Color(0xFF4A2340),
    colorStatusSuccess: Color(0xFF8FD9B6),
    colorStatusOnSuccess: Color(0xFF4A2340),
    colorStatusSuccessText: Color(0xFF2E7A5B),
    colorStatusDanger: Color(0xFFF29CA3),
    colorStatusOnDanger: Color(0xFF4A2340),
    colorStatusDangerText: Color(0xFFA8404D),
    colorStatusWarning: Color(0xFFF7D08A),
    colorStatusOnWarning: Color(0xFF4A2340),
    colorGameXp: Color(0xFFF7D08A),
    colorGameStreak: Color(0xFFF9B48A),
    colorGameOn: Color(0xFF4A2340),
    colorTintPrimaryBg: Color(0xFFFCE4EE),
    colorTintPrimaryText: Color(0xFFA93E70),
    colorTintSecondaryBg: Color(0xFFEEE7FB),
    colorTintSecondaryText: Color(0xFF6A4FB3),
    colorTintSuccessBg: Color(0xFFE2F5EC),
    colorTintSuccessText: Color(0xFF2E7A5B),
    colorTintXpBg: Color(0xFFFBF0D6),
    colorTintXpText: Color(0xFF86621A),
    colorTintWarningBg: Color(0xFFFDEBDD),
    colorTintWarningText: Color(0xFF9C5126),
    colorTintDangerBg: Color(0xFFFCE6E8),
    colorTintDangerText: Color(0xFFA8404D),
    fontFamilyDisplay: 'Fredoka',
    fontFamilyBody: 'Nunito',
    fontWeightDisplayBold: FontWeight.w600,
    fontWeightDisplaySemibold: FontWeight.w500,
    fontWeightBodyRegular: FontWeight.w400,
    fontWeightBodyMedium: FontWeight.w600,
    fontWeightBodySemibold: FontWeight.w700,
  );

  static const List<AppTokens> values = [gamer, cozy];

  final String name;
  final Brightness brightness;
  final double radiusSm;
  final double radiusMd;
  final double radiusLg;
  final double radiusFull;
  final Color colorBgCanvas;
  final Color colorBgSurface;
  final Color colorBgSurfaceAlt;
  final Color colorBorderDefault;
  final Color colorBorderStrong;
  final Color colorTextPrimary;
  final Color colorTextSecondary;
  final Color colorTextDisabled;
  final Color colorPrimaryDefault;
  final Color colorPrimaryHover;
  final Color colorPrimarySubtle;
  final Color colorPrimaryOn;
  final Color colorPrimaryText;
  final Color colorSecondaryDefault;
  final Color colorSecondaryOn;
  final Color colorAccentDefault;
  final Color colorAccentOn;
  final Color colorStatusSuccess;
  final Color colorStatusOnSuccess;
  final Color colorStatusSuccessText;
  final Color colorStatusDanger;
  final Color colorStatusOnDanger;
  final Color colorStatusDangerText;
  final Color colorStatusWarning;
  final Color colorStatusOnWarning;
  final Color colorGameXp;
  final Color colorGameStreak;
  final Color colorGameOn;
  final Color colorTintPrimaryBg;
  final Color colorTintPrimaryText;
  final Color colorTintSecondaryBg;
  final Color colorTintSecondaryText;
  final Color colorTintSuccessBg;
  final Color colorTintSuccessText;
  final Color colorTintXpBg;
  final Color colorTintXpText;
  final Color colorTintWarningBg;
  final Color colorTintWarningText;
  final Color colorTintDangerBg;
  final Color colorTintDangerText;
  final String fontFamilyDisplay;
  final String fontFamilyBody;
  final FontWeight fontWeightDisplayBold;
  final FontWeight fontWeightDisplaySemibold;
  final FontWeight fontWeightBodyRegular;
  final FontWeight fontWeightBodyMedium;
  final FontWeight fontWeightBodySemibold;

  Map<String, Color> get colors => {
    'color/bg/canvas': colorBgCanvas,
    'color/bg/surface': colorBgSurface,
    'color/bg/surface-alt': colorBgSurfaceAlt,
    'color/border/default': colorBorderDefault,
    'color/border/strong': colorBorderStrong,
    'color/text/primary': colorTextPrimary,
    'color/text/secondary': colorTextSecondary,
    'color/text/disabled': colorTextDisabled,
    'color/primary/default': colorPrimaryDefault,
    'color/primary/hover': colorPrimaryHover,
    'color/primary/subtle': colorPrimarySubtle,
    'color/primary/on': colorPrimaryOn,
    'color/primary/text': colorPrimaryText,
    'color/secondary/default': colorSecondaryDefault,
    'color/secondary/on': colorSecondaryOn,
    'color/accent/default': colorAccentDefault,
    'color/accent/on': colorAccentOn,
    'color/status/success': colorStatusSuccess,
    'color/status/on-success': colorStatusOnSuccess,
    'color/status/success-text': colorStatusSuccessText,
    'color/status/danger': colorStatusDanger,
    'color/status/on-danger': colorStatusOnDanger,
    'color/status/danger-text': colorStatusDangerText,
    'color/status/warning': colorStatusWarning,
    'color/status/on-warning': colorStatusOnWarning,
    'color/game/xp': colorGameXp,
    'color/game/streak': colorGameStreak,
    'color/game/on': colorGameOn,
    'color/tint/primary/bg': colorTintPrimaryBg,
    'color/tint/primary/text': colorTintPrimaryText,
    'color/tint/secondary/bg': colorTintSecondaryBg,
    'color/tint/secondary/text': colorTintSecondaryText,
    'color/tint/success/bg': colorTintSuccessBg,
    'color/tint/success/text': colorTintSuccessText,
    'color/tint/xp/bg': colorTintXpBg,
    'color/tint/xp/text': colorTintXpText,
    'color/tint/warning/bg': colorTintWarningBg,
    'color/tint/warning/text': colorTintWarningText,
    'color/tint/danger/bg': colorTintDangerBg,
    'color/tint/danger/text': colorTintDangerText,
  };

  Map<String, double> get radii => {
    'radius/sm': radiusSm,
    'radius/md': radiusMd,
    'radius/lg': radiusLg,
    'radius/full': radiusFull,
  };

  @override
  AppTokens copyWith({
    String? name,
    Brightness? brightness,
    double? radiusSm,
    double? radiusMd,
    double? radiusLg,
    double? radiusFull,
    Color? colorBgCanvas,
    Color? colorBgSurface,
    Color? colorBgSurfaceAlt,
    Color? colorBorderDefault,
    Color? colorBorderStrong,
    Color? colorTextPrimary,
    Color? colorTextSecondary,
    Color? colorTextDisabled,
    Color? colorPrimaryDefault,
    Color? colorPrimaryHover,
    Color? colorPrimarySubtle,
    Color? colorPrimaryOn,
    Color? colorPrimaryText,
    Color? colorSecondaryDefault,
    Color? colorSecondaryOn,
    Color? colorAccentDefault,
    Color? colorAccentOn,
    Color? colorStatusSuccess,
    Color? colorStatusOnSuccess,
    Color? colorStatusSuccessText,
    Color? colorStatusDanger,
    Color? colorStatusOnDanger,
    Color? colorStatusDangerText,
    Color? colorStatusWarning,
    Color? colorStatusOnWarning,
    Color? colorGameXp,
    Color? colorGameStreak,
    Color? colorGameOn,
    Color? colorTintPrimaryBg,
    Color? colorTintPrimaryText,
    Color? colorTintSecondaryBg,
    Color? colorTintSecondaryText,
    Color? colorTintSuccessBg,
    Color? colorTintSuccessText,
    Color? colorTintXpBg,
    Color? colorTintXpText,
    Color? colorTintWarningBg,
    Color? colorTintWarningText,
    Color? colorTintDangerBg,
    Color? colorTintDangerText,
    String? fontFamilyDisplay,
    String? fontFamilyBody,
    FontWeight? fontWeightDisplayBold,
    FontWeight? fontWeightDisplaySemibold,
    FontWeight? fontWeightBodyRegular,
    FontWeight? fontWeightBodyMedium,
    FontWeight? fontWeightBodySemibold,
  }) => AppTokens(
    name: name ?? this.name,
    brightness: brightness ?? this.brightness,
    radiusSm: radiusSm ?? this.radiusSm,
    radiusMd: radiusMd ?? this.radiusMd,
    radiusLg: radiusLg ?? this.radiusLg,
    radiusFull: radiusFull ?? this.radiusFull,
    colorBgCanvas: colorBgCanvas ?? this.colorBgCanvas,
    colorBgSurface: colorBgSurface ?? this.colorBgSurface,
    colorBgSurfaceAlt: colorBgSurfaceAlt ?? this.colorBgSurfaceAlt,
    colorBorderDefault: colorBorderDefault ?? this.colorBorderDefault,
    colorBorderStrong: colorBorderStrong ?? this.colorBorderStrong,
    colorTextPrimary: colorTextPrimary ?? this.colorTextPrimary,
    colorTextSecondary: colorTextSecondary ?? this.colorTextSecondary,
    colorTextDisabled: colorTextDisabled ?? this.colorTextDisabled,
    colorPrimaryDefault: colorPrimaryDefault ?? this.colorPrimaryDefault,
    colorPrimaryHover: colorPrimaryHover ?? this.colorPrimaryHover,
    colorPrimarySubtle: colorPrimarySubtle ?? this.colorPrimarySubtle,
    colorPrimaryOn: colorPrimaryOn ?? this.colorPrimaryOn,
    colorPrimaryText: colorPrimaryText ?? this.colorPrimaryText,
    colorSecondaryDefault: colorSecondaryDefault ?? this.colorSecondaryDefault,
    colorSecondaryOn: colorSecondaryOn ?? this.colorSecondaryOn,
    colorAccentDefault: colorAccentDefault ?? this.colorAccentDefault,
    colorAccentOn: colorAccentOn ?? this.colorAccentOn,
    colorStatusSuccess: colorStatusSuccess ?? this.colorStatusSuccess,
    colorStatusOnSuccess: colorStatusOnSuccess ?? this.colorStatusOnSuccess,
    colorStatusSuccessText:
        colorStatusSuccessText ?? this.colorStatusSuccessText,
    colorStatusDanger: colorStatusDanger ?? this.colorStatusDanger,
    colorStatusOnDanger: colorStatusOnDanger ?? this.colorStatusOnDanger,
    colorStatusDangerText: colorStatusDangerText ?? this.colorStatusDangerText,
    colorStatusWarning: colorStatusWarning ?? this.colorStatusWarning,
    colorStatusOnWarning: colorStatusOnWarning ?? this.colorStatusOnWarning,
    colorGameXp: colorGameXp ?? this.colorGameXp,
    colorGameStreak: colorGameStreak ?? this.colorGameStreak,
    colorGameOn: colorGameOn ?? this.colorGameOn,
    colorTintPrimaryBg: colorTintPrimaryBg ?? this.colorTintPrimaryBg,
    colorTintPrimaryText: colorTintPrimaryText ?? this.colorTintPrimaryText,
    colorTintSecondaryBg: colorTintSecondaryBg ?? this.colorTintSecondaryBg,
    colorTintSecondaryText:
        colorTintSecondaryText ?? this.colorTintSecondaryText,
    colorTintSuccessBg: colorTintSuccessBg ?? this.colorTintSuccessBg,
    colorTintSuccessText: colorTintSuccessText ?? this.colorTintSuccessText,
    colorTintXpBg: colorTintXpBg ?? this.colorTintXpBg,
    colorTintXpText: colorTintXpText ?? this.colorTintXpText,
    colorTintWarningBg: colorTintWarningBg ?? this.colorTintWarningBg,
    colorTintWarningText: colorTintWarningText ?? this.colorTintWarningText,
    colorTintDangerBg: colorTintDangerBg ?? this.colorTintDangerBg,
    colorTintDangerText: colorTintDangerText ?? this.colorTintDangerText,
    fontFamilyDisplay: fontFamilyDisplay ?? this.fontFamilyDisplay,
    fontFamilyBody: fontFamilyBody ?? this.fontFamilyBody,
    fontWeightDisplayBold: fontWeightDisplayBold ?? this.fontWeightDisplayBold,
    fontWeightDisplaySemibold:
        fontWeightDisplaySemibold ?? this.fontWeightDisplaySemibold,
    fontWeightBodyRegular: fontWeightBodyRegular ?? this.fontWeightBodyRegular,
    fontWeightBodyMedium: fontWeightBodyMedium ?? this.fontWeightBodyMedium,
    fontWeightBodySemibold:
        fontWeightBodySemibold ?? this.fontWeightBodySemibold,
  );

  @override
  AppTokens lerp(AppTokens? other, double t) {
    if (other == null) return this;
    return AppTokens(
      name: t < 0.5 ? name : other.name,
      brightness: t < 0.5 ? brightness : other.brightness,
      radiusSm: lerpDouble(radiusSm, other.radiusSm, t)!,
      radiusMd: lerpDouble(radiusMd, other.radiusMd, t)!,
      radiusLg: lerpDouble(radiusLg, other.radiusLg, t)!,
      radiusFull: lerpDouble(radiusFull, other.radiusFull, t)!,
      colorBgCanvas: Color.lerp(colorBgCanvas, other.colorBgCanvas, t)!,
      colorBgSurface: Color.lerp(colorBgSurface, other.colorBgSurface, t)!,
      colorBgSurfaceAlt: Color.lerp(
        colorBgSurfaceAlt,
        other.colorBgSurfaceAlt,
        t,
      )!,
      colorBorderDefault: Color.lerp(
        colorBorderDefault,
        other.colorBorderDefault,
        t,
      )!,
      colorBorderStrong: Color.lerp(
        colorBorderStrong,
        other.colorBorderStrong,
        t,
      )!,
      colorTextPrimary: Color.lerp(
        colorTextPrimary,
        other.colorTextPrimary,
        t,
      )!,
      colorTextSecondary: Color.lerp(
        colorTextSecondary,
        other.colorTextSecondary,
        t,
      )!,
      colorTextDisabled: Color.lerp(
        colorTextDisabled,
        other.colorTextDisabled,
        t,
      )!,
      colorPrimaryDefault: Color.lerp(
        colorPrimaryDefault,
        other.colorPrimaryDefault,
        t,
      )!,
      colorPrimaryHover: Color.lerp(
        colorPrimaryHover,
        other.colorPrimaryHover,
        t,
      )!,
      colorPrimarySubtle: Color.lerp(
        colorPrimarySubtle,
        other.colorPrimarySubtle,
        t,
      )!,
      colorPrimaryOn: Color.lerp(colorPrimaryOn, other.colorPrimaryOn, t)!,
      colorPrimaryText: Color.lerp(
        colorPrimaryText,
        other.colorPrimaryText,
        t,
      )!,
      colorSecondaryDefault: Color.lerp(
        colorSecondaryDefault,
        other.colorSecondaryDefault,
        t,
      )!,
      colorSecondaryOn: Color.lerp(
        colorSecondaryOn,
        other.colorSecondaryOn,
        t,
      )!,
      colorAccentDefault: Color.lerp(
        colorAccentDefault,
        other.colorAccentDefault,
        t,
      )!,
      colorAccentOn: Color.lerp(colorAccentOn, other.colorAccentOn, t)!,
      colorStatusSuccess: Color.lerp(
        colorStatusSuccess,
        other.colorStatusSuccess,
        t,
      )!,
      colorStatusOnSuccess: Color.lerp(
        colorStatusOnSuccess,
        other.colorStatusOnSuccess,
        t,
      )!,
      colorStatusSuccessText: Color.lerp(
        colorStatusSuccessText,
        other.colorStatusSuccessText,
        t,
      )!,
      colorStatusDanger: Color.lerp(
        colorStatusDanger,
        other.colorStatusDanger,
        t,
      )!,
      colorStatusOnDanger: Color.lerp(
        colorStatusOnDanger,
        other.colorStatusOnDanger,
        t,
      )!,
      colorStatusDangerText: Color.lerp(
        colorStatusDangerText,
        other.colorStatusDangerText,
        t,
      )!,
      colorStatusWarning: Color.lerp(
        colorStatusWarning,
        other.colorStatusWarning,
        t,
      )!,
      colorStatusOnWarning: Color.lerp(
        colorStatusOnWarning,
        other.colorStatusOnWarning,
        t,
      )!,
      colorGameXp: Color.lerp(colorGameXp, other.colorGameXp, t)!,
      colorGameStreak: Color.lerp(colorGameStreak, other.colorGameStreak, t)!,
      colorGameOn: Color.lerp(colorGameOn, other.colorGameOn, t)!,
      colorTintPrimaryBg: Color.lerp(
        colorTintPrimaryBg,
        other.colorTintPrimaryBg,
        t,
      )!,
      colorTintPrimaryText: Color.lerp(
        colorTintPrimaryText,
        other.colorTintPrimaryText,
        t,
      )!,
      colorTintSecondaryBg: Color.lerp(
        colorTintSecondaryBg,
        other.colorTintSecondaryBg,
        t,
      )!,
      colorTintSecondaryText: Color.lerp(
        colorTintSecondaryText,
        other.colorTintSecondaryText,
        t,
      )!,
      colorTintSuccessBg: Color.lerp(
        colorTintSuccessBg,
        other.colorTintSuccessBg,
        t,
      )!,
      colorTintSuccessText: Color.lerp(
        colorTintSuccessText,
        other.colorTintSuccessText,
        t,
      )!,
      colorTintXpBg: Color.lerp(colorTintXpBg, other.colorTintXpBg, t)!,
      colorTintXpText: Color.lerp(colorTintXpText, other.colorTintXpText, t)!,
      colorTintWarningBg: Color.lerp(
        colorTintWarningBg,
        other.colorTintWarningBg,
        t,
      )!,
      colorTintWarningText: Color.lerp(
        colorTintWarningText,
        other.colorTintWarningText,
        t,
      )!,
      colorTintDangerBg: Color.lerp(
        colorTintDangerBg,
        other.colorTintDangerBg,
        t,
      )!,
      colorTintDangerText: Color.lerp(
        colorTintDangerText,
        other.colorTintDangerText,
        t,
      )!,
      fontFamilyDisplay: t < 0.5 ? fontFamilyDisplay : other.fontFamilyDisplay,
      fontFamilyBody: t < 0.5 ? fontFamilyBody : other.fontFamilyBody,
      fontWeightDisplayBold: FontWeight.lerp(
        fontWeightDisplayBold,
        other.fontWeightDisplayBold,
        t,
      )!,
      fontWeightDisplaySemibold: FontWeight.lerp(
        fontWeightDisplaySemibold,
        other.fontWeightDisplaySemibold,
        t,
      )!,
      fontWeightBodyRegular: FontWeight.lerp(
        fontWeightBodyRegular,
        other.fontWeightBodyRegular,
        t,
      )!,
      fontWeightBodyMedium: FontWeight.lerp(
        fontWeightBodyMedium,
        other.fontWeightBodyMedium,
        t,
      )!,
      fontWeightBodySemibold: FontWeight.lerp(
        fontWeightBodySemibold,
        other.fontWeightBodySemibold,
        t,
      )!,
    );
  }
}

extension AppTokensContext on BuildContext {
  AppTokens get tokens => Theme.of(this).extension<AppTokens>()!;
}
