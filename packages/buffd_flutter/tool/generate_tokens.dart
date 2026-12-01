import 'dart:convert';
import 'dart:io';

import 'package:dart_style/dart_style.dart';
import 'package:path/path.dart' as p;
import 'package:pub_semver/pub_semver.dart';

const _sourcePath = '../../docs/design/tokens/temas.json';
const _outputDir = 'lib/core/design_system/tokens';

final _formatter = DartFormatter(languageVersion: Version(3, 14, 0));

final _colorPattern = RegExp(r'^#([0-9A-Fa-f]{6}|[0-9A-Fa-f]{8})$');

const _fontWeights = {
  'Regular': 400,
  'Medium': 500,
  'SemiBold': 600,
  'Semi Bold': 600,
  'Bold': 700,
  'ExtraBold': 800,
};

const _displayRoles = {'display', 'heading', 'numeric'};
const _bodyRoles = {'body', 'label', 'caption'};

class TokensFormatException implements Exception {
  const TokensFormatException(this.message);

  final String message;

  @override
  String toString() => 'TokensFormatException: $message';
}

void main() {
  try {
    final json = jsonDecode(
      File(_sourcePath).readAsStringSync(),
    ) as Map<String, dynamic>;
    for (final MapEntry(key: name, value: content) in generateTokens(
      json,
    ).entries) {
      File(p.join(_outputDir, name)).writeAsStringSync(content);
    }
  } on TokensFormatException catch (error) {
    stderr.writeln(error.message);
    exitCode = 1;
  }
}

String tokenName(String path) {
  final words = path
      .split(RegExp('[/-]'))
      .where((word) => word.isNotEmpty)
      .toList();
  return [
    words.first.toLowerCase(),
    for (final word in words.skip(1)) word[0].toUpperCase() + word.substring(1),
  ].join();
}

Map<String, String> generateTokens(Map<String, dynamic> json) {
  final version = json['versao'] as String;
  final themes = _readThemes(json['temas'] as Map<String, dynamic>);
  final tokens = _themeTokens(themes);
  final shared = json['compartilhado'] as Map<String, dynamic>;
  final spacing = _readSpacing(shared['spacing'] as Map<String, dynamic>);
  final styles = _readStyles(
    shared['typography'] as Map<String, dynamic>,
    tokens,
  );
  return {
    'app_tokens.g.dart': _format(_renderTokens(version, themes, tokens)),
    'app_spacing.g.dart': _format(_renderSpacing(spacing)),
    'app_typography.g.dart': _format(_renderTypography(styles)),
  };
}

String _format(String source) => _formatter.format(source);

enum _Kind { color, number, family, weight }

class _Token {
  const _Token(this.path, this.kind);

  final String path;
  final _Kind kind;

  String get name => tokenName(path);
}

class _Theme {
  const _Theme({
    required this.key,
    required this.name,
    required this.brightness,
    required this.values,
  });

  final String key;
  final String name;
  final String brightness;
  final Map<String, Object> values;

  String get identifier => tokenName(key);
}

class _TextStyleToken {
  const _TextStyleToken({
    required this.name,
    required this.size,
    required this.lineHeight,
    required this.role,
    required this.weightToken,
  });

  final String name;
  final num size;
  final num lineHeight;
  final String role;
  final String weightToken;
}

List<_Theme> _readThemes(Map<String, dynamic> json) {
  final themes = [
    for (final MapEntry(:key, :value) in json.entries)
      _readTheme(key, value as Map<String, dynamic>),
  ];
  _checkBrightness(themes);
  return themes;
}

_Theme _readTheme(String key, Map<String, dynamic> json) => _Theme(
  key: key,
  name: json['nome'] as String,
  brightness: json['brilho'] as String,
  values: {
    for (final group in ['radius', 'color', 'font', 'elevation'])
      if (json[group] != null) ..._flatten(group, json[group] as Object),
  },
);

Map<String, Object> _flatten(String path, Object value) {
  if (value is! Map<String, dynamic>) return {path: value};
  return {
    for (final MapEntry(:key, value: child) in value.entries)
      ..._flatten('$path/$key', child as Object),
  };
}

void _checkBrightness(List<_Theme> themes) {
  final brightnesses = [for (final theme in themes) theme.brightness]..sort();
  if (brightnesses.length != 2 ||
      brightnesses.first != 'dark' ||
      brightnesses.last != 'light') {
    throw const TokensFormatException(
      'Expected exactly one theme with brilho "dark" and one with "light".',
    );
  }
}

List<_Token> _themeTokens(List<_Theme> themes) {
  _checkSameKeys(themes);
  final tokens = [
    for (final path in themes.first.values.keys) _Token(path, _kindOf(path)),
  ];
  _checkUniqueNames(tokens.map((token) => token.path));
  for (final theme in themes) {
    for (final token in tokens) {
      _checkValue(theme, token);
    }
  }
  return tokens;
}

void _checkSameKeys(List<_Theme> themes) {
  final allPaths = {for (final theme in themes) ...theme.values.keys};
  for (final theme in themes) {
    final missing = allPaths.difference(theme.values.keys.toSet());
    if (missing.isNotEmpty) {
      throw TokensFormatException(
        'Theme "${theme.key}" is missing ${missing.join(', ')}.',
      );
    }
  }
}

void _checkUniqueNames(Iterable<String> paths) {
  final seen = <String, String>{};
  for (final path in paths) {
    final previous = seen[tokenName(path)];
    if (previous != null) {
      throw TokensFormatException(
        '$previous and $path both become ${tokenName(path)}.',
      );
    }
    seen[tokenName(path)] = path;
  }
}

_Kind _kindOf(String path) {
  if (path.startsWith('color/')) return _Kind.color;
  if (path.startsWith('font/family/')) return _Kind.family;
  if (path.startsWith('font/weight/')) return _Kind.weight;
  return _Kind.number;
}

void _checkValue(_Theme theme, _Token token) {
  final value = theme.values[token.path];
  final valid = switch (token.kind) {
    _Kind.color => value is String && _colorPattern.hasMatch(value),
    _Kind.number => value is num,
    _Kind.family => value is String && value.isNotEmpty,
    _Kind.weight => _fontWeights.containsKey(value),
  };
  if (!valid) {
    throw TokensFormatException(
      'Invalid value "$value" for ${token.path} in theme "${theme.key}".',
    );
  }
}

Map<String, num> _readSpacing(Map<String, dynamic> json) {
  final spacing = {
    for (final MapEntry(:key, :value) in json.entries)
      'spacing/$key': value as num,
  };
  _checkUniqueNames(spacing.keys);
  return spacing;
}

List<_TextStyleToken> _readStyles(
  Map<String, dynamic> json,
  List<_Token> tokens,
) {
  final weightPaths = {for (final token in tokens) token.path};
  final styles = [
    for (final MapEntry(:key, :value) in json.entries)
      if (value is List) _readStyle(key, value.cast<num>(), weightPaths),
  ];
  _checkUniqueNames(styles.map((style) => 'typography/${style.name}'));
  return styles;
}

_TextStyleToken _readStyle(
  String key,
  List<num> values,
  Set<String> weightPaths,
) {
  final role = _roleOf(key);
  final weightPath = 'font/weight/$role-${_weightName(values[2])}';
  if (!weightPaths.contains(weightPath)) {
    throw TokensFormatException(
      'Text style "$key" needs the theme variable $weightPath.',
    );
  }
  return _TextStyleToken(
    name: key,
    size: values[0],
    lineHeight: values[1],
    role: role,
    weightToken: tokenName(weightPath),
  );
}

String _roleOf(String style) {
  final prefix = style.split('-').first;
  if (_displayRoles.contains(prefix)) return 'display';
  if (_bodyRoles.contains(prefix)) return 'body';
  throw TokensFormatException(
    'Text style "$style" has no display or body role.',
  );
}

String _weightName(num weight) => switch (weight) {
  <= 400 => 'regular',
  <= 500 => 'medium',
  <= 600 => 'semibold',
  _ => 'bold',
};

String _dartType(_Kind kind) => switch (kind) {
  _Kind.color => 'Color',
  _Kind.number => 'double',
  _Kind.family => 'String',
  _Kind.weight => 'FontWeight',
};

String _dartValue(_Kind kind, Object value) => switch (kind) {
  _Kind.color => 'Color(${_colorHex(value as String)})',
  _Kind.number => _number(value as num),
  _Kind.family => "'$value'",
  _Kind.weight => 'FontWeight.w${_fontWeights[value]}',
};

String _lerp(_Token token) {
  final name = token.name;
  return switch (token.kind) {
    _Kind.color => 'Color.lerp($name, other.$name, t)!',
    _Kind.number => 'lerpDouble($name, other.$name, t)!',
    _Kind.family => 't < 0.5 ? $name : other.$name',
    _Kind.weight => 'FontWeight.lerp($name, other.$name, t)!',
  };
}

String _colorHex(String color) {
  final hex = color.substring(1).toUpperCase();
  final alpha = hex.length == 8 ? hex.substring(6) : 'FF';
  return '0x$alpha${hex.substring(0, 6)}';
}

String _number(num value) =>
    value == value.roundToDouble() ? '${value.toInt()}' : '$value';

String _renderTokens(String version, List<_Theme> themes, List<_Token> tokens) {
  final fields = [
    ('name', 'String'),
    ('brightness', 'Brightness'),
    for (final token in tokens) (token.name, _dartType(token.kind)),
  ];
  return '''
import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

const String tokensVersion = '$version';

@immutable
class AppTokens extends ThemeExtension<AppTokens> {
  const AppTokens({
    ${fields.map((field) => 'required this.${field.$1},').join('\n')}
  });

  ${themes.map((theme) => _renderInstance(theme, tokens)).join('\n\n')}

  static const List<AppTokens> values = [${themes.map((theme) => theme.identifier).join(', ')}];

  ${fields.map((field) => 'final ${field.$2} ${field.$1};').join('\n')}

  Map<String, Color> get colors => {
    ${_entries(tokens.where((token) => token.kind == _Kind.color).map((token) => token.path))}
  };

  Map<String, double> get radii => {
    ${_entries(tokens.where((token) => token.path.startsWith('radius/')).map((token) => token.path))}
  };

  @override
  AppTokens copyWith({
    ${fields.map((field) => '${field.$2}? ${field.$1},').join('\n')}
  }) => AppTokens(
    ${fields.map((field) => '${field.$1}: ${field.$1} ?? this.${field.$1},').join('\n')}
  );

  @override
  AppTokens lerp(AppTokens? other, double t) {
    if (other == null) return this;
    return AppTokens(
      name: t < 0.5 ? name : other.name,
      brightness: t < 0.5 ? brightness : other.brightness,
      ${tokens.map((token) => '${token.name}: ${_lerp(token)},').join('\n')}
    );
  }
}

extension AppTokensContext on BuildContext {
  AppTokens get tokens => Theme.of(this).extension<AppTokens>()!;
}
''';
}

String _renderInstance(_Theme theme, List<_Token> tokens) =>
    '''
  static const AppTokens ${theme.identifier} = AppTokens(
    name: '${theme.name}',
    brightness: Brightness.${theme.brightness},
    ${tokens.map((token) => '${token.name}: ${_dartValue(token.kind, theme.values[token.path]!)},').join('\n')}
  );''';

String _renderSpacing(Map<String, num> spacing) =>
    '''
abstract final class AppSpacing {
  ${spacing.entries.map((entry) => 'static const double ${tokenName(entry.key)} = ${_number(entry.value)};').join('\n')}

  static const Map<String, double> values = {
    ${_entries(spacing.keys)}
  };
}
''';

String _renderTypography(List<_TextStyleToken> styles) =>
    '''
import 'package:flutter/painting.dart';

import 'app_tokens.g.dart';

abstract final class AppTypography {
  ${styles.map(_renderStyle).join('\n\n')}

  static const Map<String, TextStyle Function(AppTokens)> styles = {
    ${_entries(styles.map((style) => 'typography/${style.name}'))}
  };
}
''';

String _entries(Iterable<String> paths) =>
    paths.map((path) => "'$path': ${tokenName(path)},").join('\n');

String _renderStyle(_TextStyleToken style) {
  final family = tokenName('font/family/${style.role}');
  return '''
  static TextStyle ${tokenName('typography/${style.name}')}(AppTokens tokens) => TextStyle(
    fontFamily: tokens.$family,
    fontSize: ${_number(style.size)},
    height: ${_number(style.lineHeight)} / ${_number(style.size)},
    fontWeight: tokens.${style.weightToken},
  );''';
}
