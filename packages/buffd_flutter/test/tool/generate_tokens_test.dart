import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../../tool/generate_tokens.dart';

Map<String, dynamic> _theme({
  required String name,
  required String brightness,
  String canvas = '#0B0D14',
  String displayBold = 'Bold',
}) => {
  'nome': name,
  'brilho': brightness,
  'radius': {'md': 8, 'full': 999},
  'color': <String, dynamic>{
    'bg': {'canvas': canvas, 'surface-alt': '#1C2233'},
    'tint': {
      'primary': {'bg': '#251A55'},
    },
  },
  'font': {
    'family': {'display': 'Chakra Petch', 'body': 'Inter'},
    'weight': {
      'display-bold': displayBold,
      'display-semibold': 'SemiBold',
      'body-regular': 'Regular',
      'body-semibold': 'Semi Bold',
    },
  },
};

Map<String, dynamic> _tokens({
  Map<String, dynamic>? gamer,
  Map<String, dynamic>? cozy,
  Map<String, dynamic>? typography,
}) => {
  'versao': '1.2.0',
  'temas': {
    'gamer': gamer ?? _theme(name: 'Gamer', brightness: 'dark'),
    'cozy':
        cozy ??
        _theme(
          name: 'Cozy',
          brightness: 'light',
          canvas: '#FFF7F280',
          displayBold: 'SemiBold',
        ),
  },
  'compartilhado': {
    'spacing': {'0': 0, '2xs': 2, 'lg': 16},
    'typography':
        typography ??
        {
          'family': 'Inter',
          'heading-h1': [24, 32, 700],
          'body-strong': [14, 20, 600],
          'numeric-stat': [20, 24, 800],
        },
  },
};

Matcher _throwsTokensError(String fragment) => throwsA(
  isA<TokensFormatException>().having(
    (error) => error.message,
    'message',
    contains(fragment),
  ),
);

void main() {
  group('token names', () {
    test('join the variable path in camelCase', () {
      expect(tokenName('color/bg/canvas'), 'colorBgCanvas');
      expect(tokenName('color/bg/surface-alt'), 'colorBgSurfaceAlt');
      expect(tokenName('color/tint/primary/bg'), 'colorTintPrimaryBg');
      expect(tokenName('typography/heading-h2'), 'typographyHeadingH2');
      expect(tokenName('spacing/2xs'), 'spacing2xs');
      expect(tokenName('spacing/0'), 'spacing0');
    });
  });

  group('validation', () {
    test('fails when the themes have different keys', () {
      final cozy = _theme(name: 'Cozy', brightness: 'light');
      (cozy['color'] as Map<String, dynamic>).remove('tint');

      expect(
        () => generateTokens(_tokens(cozy: cozy)),
        _throwsTokensError('color/tint/primary/bg'),
      );
    });

    test('fails on a color outside #RRGGBB or #RRGGBBAA', () {
      expect(
        () => generateTokens(
          _tokens(
            gamer: _theme(name: 'Gamer', brightness: 'dark', canvas: '#FFF'),
          ),
        ),
        _throwsTokensError('color/bg/canvas'),
      );
    });

    test('fails on an unknown font weight name', () {
      expect(
        () => generateTokens(
          _tokens(
            gamer: _theme(
              name: 'Gamer',
              brightness: 'dark',
              displayBold: 'Black',
            ),
          ),
        ),
        _throwsTokensError('Black'),
      );
    });

    test('fails when two variables share a camelCase name', () {
      final gamer = _theme(name: 'Gamer', brightness: 'dark');
      final cozy = _theme(name: 'Cozy', brightness: 'light');
      for (final theme in [gamer, cozy]) {
        (theme['color'] as Map<String, dynamic>)['bg-canvas'] = '#000000';
      }

      expect(
        () => generateTokens(_tokens(gamer: gamer, cozy: cozy)),
        _throwsTokensError('colorBgCanvas'),
      );
    });

    test('fails without exactly one dark and one light theme', () {
      expect(
        () => generateTokens(
          _tokens(
            cozy: _theme(name: 'Cozy', brightness: 'dark'),
          ),
        ),
        _throwsTokensError('brilho'),
      );
    });

    test('fails on a text style without a matching theme weight', () {
      expect(
        () => generateTokens(
          _tokens(
            typography: {
              'label': [12, 16, 500],
            },
          ),
        ),
        _throwsTokensError('font/weight/body-medium'),
      );
    });
  });

  group('output', () {
    late Map<String, String> files;

    setUp(() => files = generateTokens(_tokens()));

    test('writes the three token files', () {
      expect(files.keys, {
        'app_tokens.g.dart',
        'app_spacing.g.dart',
        'app_typography.g.dart',
      });
    });

    test('creates one AppTokens instance per theme with the version', () {
      final tokens = files['app_tokens.g.dart']!;

      expect(tokens, contains("const String tokensVersion = '1.2.0';"));
      expect(tokens, contains('class AppTokens extends ThemeExtension'));
      expect(tokens, contains('static const AppTokens gamer = AppTokens('));
      expect(tokens, contains('static const AppTokens cozy = AppTokens('));
      expect(tokens, contains('brightness: Brightness.dark'));
      expect(tokens, contains('colorBgCanvas: Color(0xFF0B0D14)'));
      expect(tokens, contains('colorBgCanvas: Color(0x80FFF7F2)'));
      expect(tokens, contains('colorTintPrimaryBg: Color(0xFF251A55)'));
      expect(tokens, contains('radiusMd: 8'));
      expect(tokens, contains("fontFamilyDisplay: 'Chakra Petch'"));
      expect(tokens, contains('fontWeightBodySemibold: FontWeight.w600'));
      expect(tokens, contains('fontWeightDisplayBold: FontWeight.w700'));
      expect(tokens, contains('fontWeightDisplayBold: FontWeight.w600'));
    });

    test('writes the shared spacing', () {
      final spacing = files['app_spacing.g.dart']!;

      expect(spacing, contains('static const double spacing0 = 0;'));
      expect(spacing, contains('static const double spacing2xs = 2;'));
      expect(spacing, contains('static const double spacingLg = 16;'));
    });

    test('builds text styles from the theme family and weight', () {
      final typography = files['app_typography.g.dart']!;

      expect(
        typography,
        contains('static TextStyle typographyHeadingH1(AppTokens tokens)'),
      );
      expect(typography, contains('fontFamily: tokens.fontFamilyDisplay'));
      expect(typography, contains('fontWeight: tokens.fontWeightDisplayBold'));
      expect(typography, contains('fontFamily: tokens.fontFamilyBody'));
      expect(typography, contains('fontWeight: tokens.fontWeightBodySemibold'));
      expect(typography, contains('height: 32 / 24'));
      expect(typography, isNot(contains('typographyFamily')));
    });

    test('lists the theme colors and radii by variable path', () {
      final tokens = files['app_tokens.g.dart']!;

      expect(tokens, contains('Map<String, Color> get colors => {'));
      expect(tokens, contains("'color/bg/canvas': colorBgCanvas,"));
      expect(tokens, contains("'color/tint/primary/bg': colorTintPrimaryBg,"));
      expect(tokens, contains('Map<String, double> get radii => {'));
      expect(tokens, contains("'radius/md': radiusMd,"));
    });

    test('lists the spacing and text styles by variable path', () {
      expect(
        files['app_spacing.g.dart'],
        contains("'spacing/2xs': spacing2xs,"),
      );
      expect(
        files['app_typography.g.dart'],
        contains("'typography/heading-h1': typographyHeadingH1,"),
      );
    });

    test('maps weights above bold to the bold variable', () {
      final typography = files['app_typography.g.dart']!;
      final numericStat = typography.substring(
        typography.indexOf('typographyNumericStat'),
      );

      expect(numericStat, contains('tokens.fontWeightDisplayBold'));
    });

    test('is deterministic', () {
      expect(generateTokens(_tokens()), files);
    });
  });

  test('the versioned token files match docs/design/tokens/temas.json', () {
    final json = File('../../docs/design/tokens/temas.json').readAsStringSync();
    final generated = generateTokens(
      jsonDecode(json) as Map<String, dynamic>,
    );

    for (final MapEntry(key: name, value: content) in generated.entries) {
      final versioned = File(
        'lib/core/design_system/tokens/$name',
      ).readAsStringSync().replaceAll('\r\n', '\n');
      expect(versioned, content, reason: name);
    }
  });
}
