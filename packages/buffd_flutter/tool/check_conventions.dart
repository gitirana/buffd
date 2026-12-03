import 'dart:convert';
import 'dart:io';

import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/source/line_info.dart';
import 'package:path/path.dart' as p;

enum ConventionRule {
  featureInternalImport('imports an internal file of another feature'),
  literalText('uses literal user-visible text outside lib/l10n'),
  literalVisualValue('uses a literal visual value outside the tokens'),
  unusedTranslationKey('declares a translation key that no Dart file reads');

  const ConventionRule(this.description);

  final String description;
}

class ConventionViolation {
  const ConventionViolation({
    required this.path,
    required this.line,
    required this.rule,
  });

  final String path;
  final int line;
  final ConventionRule rule;

  @override
  String toString() => '$path:$line ${rule.name}: ${rule.description}';
}

const _packageName = 'buffd_flutter';
const _featuresDir = 'lib/features';
const _l10nDir = 'lib/l10n';
const _tokensDir = 'lib/core/design_system/tokens';
const _templateArb = 'lib/l10n/app_pt.arb';

const _textWidgets = {'Text', 'SelectableText'};

const _textArguments = {
  'semanticsLabel',
  'semanticLabel',
  'tooltip',
  'message',
  'title',
  'label',
  'labelText',
  'hintText',
  'helperText',
  'errorText',
  'counterText',
  'prefixText',
  'suffixText',
  'text',
};

const _colorTypes = {'Color'};
const _paletteTypes = {'Colors', 'CupertinoColors'};
const _insetsTypes = {'EdgeInsets', 'EdgeInsetsDirectional'};
const _radiusTypes = {'BorderRadius', 'Radius'};

void main() {
  final violations = checkPackage(Directory.current);
  if (violations.isEmpty) return;
  violations.forEach(stderr.writeln);
  stderr.writeln('${violations.length} convention violation(s) found.');
  exitCode = 1;
}

List<ConventionViolation> checkPackage(Directory root) {
  final lib = Directory(p.join(root.path, 'lib'));
  if (!lib.existsSync()) return const [];
  final files =
      lib
          .listSync(recursive: true)
          .whereType<File>()
          .where((file) => file.path.endsWith('.dart'))
          .toList()
        ..sort((a, b) => a.path.compareTo(b.path));
  final sources = {
    for (final file in files)
      _relativePosixPath(file.path, root.path): file.readAsStringSync(),
  };
  return [
    for (final MapEntry(key: path, value: source) in sources.entries)
      ...checkSource(path: path, source: source),
    ..._checkPackageTranslationKeys(root, sources),
  ];
}

List<ConventionViolation> _checkPackageTranslationKeys(
  Directory root,
  Map<String, String> sources,
) {
  final arb = File(p.join(root.path, _templateArb));
  if (!arb.existsSync()) return const [];
  return checkTranslationKeys(
    arbPath: _templateArb,
    arbSource: arb.readAsStringSync(),
    sources: [
      for (final MapEntry(key: path, value: source) in sources.entries)
        if (!_isInside(path, _l10nDir)) source,
    ],
  );
}

List<ConventionViolation> checkTranslationKeys({
  required String arbPath,
  required String arbSource,
  required Iterable<String> sources,
}) {
  final keys = (jsonDecode(arbSource) as Map<String, Object?>).keys.where(
    (key) => !key.startsWith('@'),
  );
  final used = sources.expand(_identifiersOf).toSet();
  final lineInfo = LineInfo.fromContent(arbSource);
  return [
    for (final key in keys)
      if (!used.contains(key))
        ConventionViolation(
          path: arbPath,
          line: lineInfo.getLocation(arbSource.indexOf('"$key"')).lineNumber,
          rule: ConventionRule.unusedTranslationKey,
        ),
  ];
}

Set<String> _identifiersOf(String source) {
  final unit = parseString(content: source, throwIfDiagnostics: false).unit;
  final collector = _IdentifierCollector();
  unit.accept(collector);
  return collector.names;
}

class _IdentifierCollector extends RecursiveAstVisitor<void> {
  final names = <String>{};

  @override
  void visitSimpleIdentifier(SimpleIdentifier node) {
    names.add(node.name);
    super.visitSimpleIdentifier(node);
  }
}

List<ConventionViolation> checkSource({
  required String path,
  required String source,
}) {
  if (path.endsWith('.g.dart')) return const [];
  final unit = parseString(
    content: source,
    path: path,
    throwIfDiagnostics: false,
  ).unit;
  final visitor = _ConventionVisitor(path: path, lineInfo: unit.lineInfo);
  unit.accept(visitor);
  return visitor.violations;
}

String _relativePosixPath(String filePath, String rootPath) =>
    p.posix.joinAll(p.split(p.relative(filePath, from: rootPath)));

bool _isInside(String path, String dir) => p.posix.isWithin(dir, path);

class _ConventionVisitor extends RecursiveAstVisitor<void> {
  _ConventionVisitor({required this.path, required this.lineInfo});

  final String path;
  final LineInfo lineInfo;
  final violations = <ConventionViolation>[];

  late final bool _checksText = !_isInside(path, _l10nDir);
  late final bool _checksVisuals = !_isInside(path, _tokensDir);

  @override
  void visitImportDirective(ImportDirective node) {
    _checkDirective(node);
    super.visitImportDirective(node);
  }

  @override
  void visitExportDirective(ExportDirective node) {
    _checkDirective(node);
    super.visitExportDirective(node);
  }

  @override
  void visitInstanceCreationExpression(InstanceCreationExpression node) {
    _checkInvocation(
      _Invocation(
        type: node.constructorName.type.name.lexeme,
        constructor: node.constructorName.name?.name,
        arguments: node.argumentList,
      ),
      node,
    );
    super.visitInstanceCreationExpression(node);
  }

  @override
  void visitMethodInvocation(MethodInvocation node) {
    final invocation = _Invocation.fromMethod(node);
    if (invocation != null) _checkInvocation(invocation, node);
    super.visitMethodInvocation(node);
  }

  @override
  void visitNamedArgument(NamedArgument node) {
    final name = node.name.lexeme;
    final value = node.argumentExpression;
    if (_checksText &&
        _textArguments.contains(name) &&
        _hasLiteralWords(value)) {
      _report(node, ConventionRule.literalText);
    }
    if (_checksVisuals && name == 'fontSize' && _isNumber(value)) {
      _report(node, ConventionRule.literalVisualValue);
    }
    super.visitNamedArgument(node);
  }

  @override
  void visitPrefixedIdentifier(PrefixedIdentifier node) {
    if (_checksVisuals && _paletteTypes.contains(node.prefix.name)) {
      _report(node, ConventionRule.literalVisualValue);
    }
    super.visitPrefixedIdentifier(node);
  }

  void _checkDirective(NamespaceDirective node) {
    final uri = node.uri.stringValue;
    if (uri == null) return;
    final target = _resolveLibPath(uri);
    if (target != null && _isForeignFeatureInternal(target)) {
      _report(node, ConventionRule.featureInternalImport);
    }
  }

  String? _resolveLibPath(String uri) {
    const packagePrefix = 'package:$_packageName/';
    if (uri.startsWith(packagePrefix)) {
      return 'lib/${uri.substring(packagePrefix.length)}';
    }
    if (uri.contains(':')) return null;
    return p.posix.normalize(p.posix.join(p.posix.dirname(path), uri));
  }

  bool _isForeignFeatureInternal(String target) {
    final feature = _featureOf(target);
    if (feature == null || feature == _featureOf(path)) return false;
    return target != '$_featuresDir/$feature/$feature.dart';
  }

  String? _featureOf(String filePath) {
    if (!_isInside(filePath, _featuresDir)) return null;
    final segments = p.posix.split(
      p.posix.relative(filePath, from: _featuresDir),
    );
    return segments.length > 1 ? segments.first : null;
  }

  void _checkInvocation(_Invocation invocation, AstNode node) {
    if (_checksText && _isLiteralTextWidget(invocation)) {
      _report(node, ConventionRule.literalText);
    }
    if (_checksVisuals && _isLiteralVisual(invocation)) {
      _report(node, ConventionRule.literalVisualValue);
    }
  }

  bool _isLiteralTextWidget(_Invocation invocation) {
    if (!_textWidgets.contains(invocation.type)) return false;
    if (invocation.constructor != null) return false;
    final first = invocation.positional.firstOrNull;
    return first != null && _hasLiteralWords(first);
  }

  bool _isLiteralVisual(_Invocation invocation) {
    final type = invocation.type;
    if (_colorTypes.contains(type)) return true;
    if (_insetsTypes.contains(type) || _radiusTypes.contains(type)) {
      return invocation.values.any(_isNumber);
    }
    return false;
  }

  void _report(AstNode node, ConventionRule rule) {
    violations.add(
      ConventionViolation(
        path: path,
        line: lineInfo.getLocation(node.offset).lineNumber,
        rule: rule,
      ),
    );
  }
}

class _Invocation {
  const _Invocation({
    required this.type,
    required this.constructor,
    required this.arguments,
  });

  final String type;
  final String? constructor;
  final ArgumentList arguments;

  static _Invocation? fromMethod(MethodInvocation node) {
    final target = node.target;
    if (target == null) {
      return _Invocation(
        type: node.methodName.name,
        constructor: null,
        arguments: node.argumentList,
      );
    }
    if (target is SimpleIdentifier) {
      return _Invocation(
        type: target.name,
        constructor: node.methodName.name,
        arguments: node.argumentList,
      );
    }
    return null;
  }

  Iterable<Expression> get positional => arguments.arguments
      .where((argument) => argument is! NamedArgument)
      .map((argument) => argument.argumentExpression);

  Iterable<Expression> get values =>
      arguments.arguments.map((argument) => argument.argumentExpression);
}

bool _isNumber(Expression expression) {
  if (expression is IntegerLiteral || expression is DoubleLiteral) return true;
  if (expression is PrefixExpression) return _isNumber(expression.operand);
  if (expression is ParenthesizedExpression) {
    return _isNumber(expression.expression);
  }
  return false;
}

bool _hasLiteralWords(Expression expression) => switch (expression) {
  SimpleStringLiteral(:final value) => value.trim().isNotEmpty,
  AdjacentStrings(:final strings) => strings.any(_hasLiteralWords),
  StringInterpolation(:final elements) =>
    elements.whereType<InterpolationString>().any(
      (element) => element.value.trim().isNotEmpty,
    ),
  _ => false,
};
