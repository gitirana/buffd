import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import '../../tool/check_conventions.dart';

const _widgetPath = 'lib/features/library/presentation/library_screen.dart';
const _tokensPath = 'lib/core/design_system/tokens/app_tokens.g.dart';

List<ConventionRule> _rules(String path, String source) => [
  for (final violation in checkSource(path: path, source: source))
    violation.rule,
];

void main() {
  group('feature internal import', () {
    test('flags a package import of another feature internal file', () {
      expect(
        _rules(
          _widgetPath,
          "import 'package:buffd_flutter/features/health/data/health_repository_impl.dart';",
        ),
        [ConventionRule.featureInternalImport],
      );
    });

    test('flags a relative import of another feature internal file', () {
      expect(
        _rules(
          _widgetPath,
          "import '../../health/domain/server_health.dart';",
        ),
        [ConventionRule.featureInternalImport],
      );
    });

    test('flags an export of another feature internal file', () {
      expect(
        _rules(
          'lib/features/library/library.dart',
          "export 'package:buffd_flutter/features/health/domain/server_health.dart';",
        ),
        [ConventionRule.featureInternalImport],
      );
    });

    test('flags a file outside features importing a feature internal', () {
      expect(
        _rules(
          'lib/app/router.dart',
          "import 'package:buffd_flutter/features/health/presentation/health_screen.dart';",
        ),
        [ConventionRule.featureInternalImport],
      );
    });

    test('allows the public file of another feature', () {
      expect(
        _rules(
          _widgetPath,
          "import 'package:buffd_flutter/features/health/health.dart';",
        ),
        isEmpty,
      );
    });

    test('allows internal files of the same feature', () {
      expect(
        _rules(
          _widgetPath,
          "import '../domain/library_entry.dart';\n"
          "import 'package:buffd_flutter/features/library/data/library_repository.dart';",
        ),
        isEmpty,
      );
    });

    test('allows packages and core imports', () {
      expect(
        _rules(
          _widgetPath,
          "import 'package:flutter/widgets.dart';\n"
          "import 'package:buffd_flutter/core/network/api_client_provider.dart';",
        ),
        isEmpty,
      );
    });
  });

  group('literal text', () {
    test('flags a literal in Text', () {
      expect(
        _rules(_widgetPath, "final w = Text('olá');"),
        [ConventionRule.literalText],
      );
    });

    test('flags a literal in a const Text', () {
      expect(
        _rules(_widgetPath, "const w = Text('olá');"),
        [ConventionRule.literalText],
      );
    });

    test('flags literals in user visible named arguments', () {
      expect(
        _rules(
          _widgetPath,
          "final a = Icon(icon, semanticsLabel: 'Voltar');\n"
          "final b = IconButton(icon: i, tooltip: 'Trocar tema');\n"
          "final c = InputDecoration(hintText: 'Buscar');",
        ),
        [
          ConventionRule.literalText,
          ConventionRule.literalText,
          ConventionRule.literalText,
        ],
      );
    });

    test('flags an interpolation with literal words', () {
      expect(
        _rules(_widgetPath, r"final w = Text('Nível $level');"),
        [ConventionRule.literalText],
      );
    });

    test('allows text from the localizations', () {
      expect(
        _rules(_widgetPath, 'final w = Text(l10n.statusAvailableTitle);'),
        isEmpty,
      );
    });

    test('allows a plain interpolation without literal words', () {
      expect(_rules(_widgetPath, r"final w = Text('$count');"), isEmpty);
    });

    test('allows literals inside lib/l10n', () {
      expect(
        _rules('lib/l10n/app_localizations_pt.dart', "final w = Text('olá');"),
        isEmpty,
      );
    });

    test('reports the line of the violation', () {
      final violations = checkSource(
        path: _widgetPath,
        source: "void a() {}\n\nfinal w = Text('olá');",
      );

      expect(violations.single.line, 3);
      expect(violations.single.path, _widgetPath);
    });
  });

  group('literal visual value', () {
    test('flags Color constructors', () {
      expect(
        _rules(
          _widgetPath,
          'final a = Color(0xFF000000);\n'
          'const b = Color(0xFF000000);\n'
          'final c = Color.fromARGB(255, 0, 0, 0);',
        ),
        [
          ConventionRule.literalVisualValue,
          ConventionRule.literalVisualValue,
          ConventionRule.literalVisualValue,
        ],
      );
    });

    test('flags Colors constants', () {
      expect(
        _rules(_widgetPath, 'final a = Colors.red;'),
        [ConventionRule.literalVisualValue],
      );
    });

    test('flags EdgeInsets with numbers', () {
      expect(
        _rules(
          _widgetPath,
          'final a = EdgeInsets.all(16);\n'
          'const b = EdgeInsets.symmetric(horizontal: 8.5);\n'
          'final c = EdgeInsets.fromLTRB(0, -4, 0, 0);',
        ),
        [
          ConventionRule.literalVisualValue,
          ConventionRule.literalVisualValue,
          ConventionRule.literalVisualValue,
        ],
      );
    });

    test('flags circular radii with numbers', () {
      expect(
        _rules(
          _widgetPath,
          'final a = BorderRadius.circular(12);\n'
          'final b = Radius.circular(4);',
        ),
        [ConventionRule.literalVisualValue, ConventionRule.literalVisualValue],
      );
    });

    test('flags a numeric fontSize', () {
      expect(
        _rules(_widgetPath, 'const s = TextStyle(fontSize: 14);'),
        [ConventionRule.literalVisualValue],
      );
    });

    test('allows values from the tokens', () {
      expect(
        _rules(
          _widgetPath,
          'final a = EdgeInsets.all(AppSpacing.md);\n'
          'final b = BorderRadius.circular(AppRadius.lg);\n'
          'final c = TextStyle(fontSize: AppTypography.body.fontSize);\n'
          'const d = EdgeInsets.zero;',
        ),
        isEmpty,
      );
    });

    test('allows literal values inside the tokens folder', () {
      expect(
        _rules(
          'lib/core/design_system/tokens/app_spacing.dart',
          'const a = Color(0xFF000000);\nfinal b = EdgeInsets.all(16);',
        ),
        isEmpty,
      );
    });
  });

  group('unused translation key', () {
    const arbPath = 'lib/l10n/app_pt.arb';
    const arb =
        '{\n'
        '  "@@locale": "pt",\n'
        '  "healthTitle": "Status do servidor",\n'
        '  "@healthTitle": {"description": "Título"},\n'
        '  "healthRetry": "Tentar de novo",\n'
        '  "@healthRetry": {"description": "Botão"}\n'
        '}\n';

    List<ConventionViolation> check(List<String> sources) =>
        checkTranslationKeys(
          arbPath: arbPath,
          arbSource: arb,
          sources: sources,
        );

    test('flags a key that no Dart file reads', () {
      final violations = check(['final w = Text(l10n.healthTitle);']);

      expect(violations.single.rule, ConventionRule.unusedTranslationKey);
      expect(violations.single.path, arbPath);
      expect(violations.single.line, 5);
    });

    test('allows keys read as getters or methods', () {
      expect(
        check([
          'final a = Text(l10n.healthTitle);',
          'final b = AppLocalizations.of(context).healthRetry;',
        ]),
        isEmpty,
      );
    });

    test('ignores metadata entries and the locale', () {
      expect(
        check(['final a = l10n.healthTitle;\nfinal b = l10n.healthRetry;']),
        isEmpty,
      );
    });

    test('does not count a key mentioned only in a string', () {
      expect(
        check([
          "final a = l10n.healthTitle;\nfinal b = 'healthRetry';",
        ]).single.rule,
        ConventionRule.unusedTranslationKey,
      );
    });

    test('checks the package ARB against lib outside lib/l10n', () {
      final root = Directory.systemTemp.createTempSync('check_conventions');
      addTearDown(() => root.deleteSync(recursive: true));
      File(p.join(root.path, 'lib', 'l10n', 'app_pt.arb'))
        ..createSync(recursive: true)
        ..writeAsStringSync(arb);
      File(p.join(root.path, 'lib', 'l10n', 'app_localizations.dart'))
        ..createSync(recursive: true)
        ..writeAsStringSync('String get healthRetry;');
      File(p.join(root.path, 'lib', 'app.dart'))
        ..createSync(recursive: true)
        ..writeAsStringSync('final a = l10n.healthTitle;');

      final violations = checkPackage(root);

      expect(violations.single.rule, ConventionRule.unusedTranslationKey);
      expect(violations.single.line, 5);
    });
  });

  test('skips generated files', () {
    expect(_rules(_tokensPath, "final w = Text('olá');"), isEmpty);
    expect(
      _rules(
        'lib/features/library/data/models.g.dart',
        'final a = Colors.red;',
      ),
      isEmpty,
    );
  });

  test('checks every Dart file under lib of a package', () {
    final root = Directory.systemTemp.createTempSync('check_conventions');
    addTearDown(() => root.deleteSync(recursive: true));
    File(p.join(root.path, 'lib', 'features', 'library', 'library.dart'))
      ..createSync(recursive: true)
      ..writeAsStringSync("final w = Text('olá');");
    File(p.join(root.path, 'test', 'library_test.dart'))
      ..createSync(recursive: true)
      ..writeAsStringSync("final w = Text('olá');");

    final violations = checkPackage(root);

    expect(violations.single.path, 'lib/features/library/library.dart');
    expect(violations.single.rule, ConventionRule.literalText);
  });
}
