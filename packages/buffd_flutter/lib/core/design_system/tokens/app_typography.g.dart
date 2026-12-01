import 'package:flutter/painting.dart';

import 'app_tokens.g.dart';

abstract final class AppTypography {
  static TextStyle typographyDisplay(AppTokens tokens) => TextStyle(
    fontFamily: tokens.fontFamilyDisplay,
    fontSize: 32,
    height: 40 / 32,
    fontWeight: tokens.fontWeightDisplayBold,
  );

  static TextStyle typographyHeadingH1(AppTokens tokens) => TextStyle(
    fontFamily: tokens.fontFamilyDisplay,
    fontSize: 24,
    height: 32 / 24,
    fontWeight: tokens.fontWeightDisplayBold,
  );

  static TextStyle typographyHeadingH2(AppTokens tokens) => TextStyle(
    fontFamily: tokens.fontFamilyDisplay,
    fontSize: 20,
    height: 28 / 20,
    fontWeight: tokens.fontWeightDisplaySemibold,
  );

  static TextStyle typographyHeadingH3(AppTokens tokens) => TextStyle(
    fontFamily: tokens.fontFamilyDisplay,
    fontSize: 17,
    height: 24 / 17,
    fontWeight: tokens.fontWeightDisplaySemibold,
  );

  static TextStyle typographyBodyLarge(AppTokens tokens) => TextStyle(
    fontFamily: tokens.fontFamilyBody,
    fontSize: 16,
    height: 24 / 16,
    fontWeight: tokens.fontWeightBodyRegular,
  );

  static TextStyle typographyBodyDefault(AppTokens tokens) => TextStyle(
    fontFamily: tokens.fontFamilyBody,
    fontSize: 14,
    height: 20 / 14,
    fontWeight: tokens.fontWeightBodyRegular,
  );

  static TextStyle typographyBodyStrong(AppTokens tokens) => TextStyle(
    fontFamily: tokens.fontFamilyBody,
    fontSize: 14,
    height: 20 / 14,
    fontWeight: tokens.fontWeightBodySemibold,
  );

  static TextStyle typographyLabel(AppTokens tokens) => TextStyle(
    fontFamily: tokens.fontFamilyBody,
    fontSize: 12,
    height: 16 / 12,
    fontWeight: tokens.fontWeightBodyMedium,
  );

  static TextStyle typographyCaption(AppTokens tokens) => TextStyle(
    fontFamily: tokens.fontFamilyBody,
    fontSize: 11,
    height: 14 / 11,
    fontWeight: tokens.fontWeightBodyRegular,
  );

  static TextStyle typographyNumericStat(AppTokens tokens) => TextStyle(
    fontFamily: tokens.fontFamilyDisplay,
    fontSize: 20,
    height: 24 / 20,
    fontWeight: tokens.fontWeightDisplayBold,
  );

  static const Map<String, TextStyle Function(AppTokens)> styles = {
    'typography/display': typographyDisplay,
    'typography/heading-h1': typographyHeadingH1,
    'typography/heading-h2': typographyHeadingH2,
    'typography/heading-h3': typographyHeadingH3,
    'typography/body-large': typographyBodyLarge,
    'typography/body-default': typographyBodyDefault,
    'typography/body-strong': typographyBodyStrong,
    'typography/label': typographyLabel,
    'typography/caption': typographyCaption,
    'typography/numeric-stat': typographyNumericStat,
  };
}
