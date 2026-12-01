import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:buffd_widgetbook/catalog.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart';

const _styleGuide = '${figmaNode}2-4';
const _tintPrefix = 'color/tint/';
const double _swatch = AppSpacing.spacing3xl;
const String _sample = 'Zerei Hollow Knight em 18 h';

String _hex(Color color) {
  final argb = color.toARGB32().toRadixString(16).padLeft(8, '0');
  final alpha = argb.substring(0, 2);
  final rgb = argb.substring(2);
  return '#${alpha == 'ff' ? rgb : '$rgb$alpha'}'.toUpperCase();
}

String _number(double value) =>
    value == value.roundToDouble() ? '${value.toInt()}' : '$value';

String _group(String path) => path.split('/')[1];

class FoundationSection extends StatelessWidget {
  const FoundationSection({
    required this.title,
    required this.children,
    super.key,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.spacingMd,
      children: [
        Text(
          title,
          style: AppTypography.typographyHeadingH3(
            tokens,
          ).copyWith(color: tokens.colorTextPrimary),
        ),
        CatalogRow(children: children),
      ],
    );
  }
}

class TokenCaption extends StatelessWidget {
  const TokenCaption({required this.name, this.value, super.key});

  final String name;
  final String? value;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          name,
          style: AppTypography.typographyLabel(
            tokens,
          ).copyWith(color: tokens.colorTextPrimary),
        ),
        if (value != null)
          Text(
            value!,
            style: AppTypography.typographyCaption(
              tokens,
            ).copyWith(color: tokens.colorTextSecondary),
          ),
      ],
    );
  }
}

class TokenSwatch extends StatelessWidget {
  const TokenSwatch({required this.name, required this.color, super.key});

  final String name;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return SizedBox(
      width: AppSizes.sideNavigationWidth,
      child: Row(
        spacing: AppSpacing.spacingSm,
        children: [
          Container(
            width: _swatch,
            height: _swatch,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(tokens.radiusSm),
              border: Border.all(color: tokens.colorBorderDefault),
            ),
          ),
          Expanded(
            child: TokenCaption(name: name, value: _hex(color)),
          ),
        ],
      ),
    );
  }
}

class TintSample extends StatelessWidget {
  const TintSample({
    required this.name,
    required this.background,
    required this.foreground,
    super.key,
  });

  final String name;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.spacingMd,
        vertical: AppSpacing.spacingXs,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(tokens.radiusFull),
      ),
      child: Text(
        name,
        style: AppTypography.typographyLabel(
          tokens,
        ).copyWith(color: foreground),
      ),
    );
  }
}

class ColorFoundation extends StatelessWidget {
  const ColorFoundation({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.tokens.colors;
    final groups = <String, Map<String, Color>>{};
    for (final MapEntry(key: path, value: color) in colors.entries) {
      (groups[_group(path)] ??= {})[path] = color;
    }
    final tints = {
      for (final path in colors.keys)
        if (path.startsWith(_tintPrefix))
          path.substring(_tintPrefix.length).split('/').first,
    };
    return CatalogFrame(
      child: CatalogColumn(
        children: [
          FoundationSection(
            title: 'Tintas',
            children: [
              for (final tint in tints)
                TintSample(
                  name: tint,
                  background: colors['$_tintPrefix$tint/bg']!,
                  foreground: colors['$_tintPrefix$tint/text']!,
                ),
            ],
          ),
          for (final MapEntry(key: group, value: entries) in groups.entries)
            FoundationSection(
              title: group,
              children: [
                for (final MapEntry(key: path, value: color) in entries.entries)
                  TokenSwatch(name: path, color: color),
              ],
            ),
        ],
      ),
    );
  }
}

class TypographyFoundation extends StatelessWidget {
  const TypographyFoundation({super.key});

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return CatalogFrame(
      child: CatalogColumn(
        children: [
          for (final MapEntry(key: path, value: style)
              in AppTypography.styles.entries)
            _TypographySample(path: path, style: style(tokens)),
        ],
      ),
    );
  }
}

class _TypographySample extends StatelessWidget {
  const _TypographySample({required this.path, required this.style});

  final String path;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    final size = style.fontSize!;
    final lineHeight = size * style.height!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.spacingXs,
      children: [
        TokenCaption(
          name: path,
          value:
              '${style.fontFamily} · ${style.fontWeight!.value} · '
              '${_number(size)}/${_number(lineHeight)}',
        ),
        Text(
          _sample,
          style: style.copyWith(color: context.tokens.colorTextPrimary),
        ),
      ],
    );
  }
}

class RadiusFoundation extends StatelessWidget {
  const RadiusFoundation({super.key});

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return CatalogFrame(
      child: CatalogRow(
        children: [
          for (final MapEntry(key: path, value: radius) in tokens.radii.entries)
            Column(
              spacing: AppSpacing.spacingSm,
              children: [
                Container(
                  width: _swatch,
                  height: _swatch,
                  decoration: BoxDecoration(
                    color: tokens.colorPrimarySubtle,
                    borderRadius: BorderRadius.circular(radius),
                    border: Border.all(color: tokens.colorPrimaryDefault),
                  ),
                ),
                TokenCaption(name: path, value: _number(radius)),
              ],
            ),
        ],
      ),
    );
  }
}

class SpacingFoundation extends StatelessWidget {
  const SpacingFoundation({super.key});

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return CatalogFrame(
      child: CatalogColumn(
        children: [
          for (final MapEntry(key: path, value: space)
              in AppSpacing.values.entries)
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: AppSpacing.spacingMd,
              children: [
                SizedBox(
                  width: AppSizes.coverMediumWidth,
                  child: TokenCaption(name: path, value: _number(space)),
                ),
                Container(
                  width: space,
                  height: AppSpacing.spacingLg,
                  color: tokens.colorPrimaryDefault,
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class IconFoundation extends StatelessWidget {
  const IconFoundation({super.key});

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return CatalogFrame(
      child: CatalogRow(
        children: [
          for (final MapEntry(key: name, value: icon) in AppIcons.all.entries)
            SizedBox(
              width: AppSizes.coverMediumWidth,
              child: Column(
                spacing: AppSpacing.spacingXs,
                children: [
                  Icon(
                    icon,
                    size: AppSizes.iconMd,
                    color: tokens.colorTextPrimary,
                  ),
                  Text(
                    name,
                    style: AppTypography.typographyCaption(
                      tokens,
                    ).copyWith(color: tokens.colorTextSecondary),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

@UseCase(
  name: 'Cores e tintas',
  type: ColorFoundation,
  path: foundationsPath,
  designLink: _styleGuide,
)
Widget colorFoundation(BuildContext context) => const ColorFoundation();

@UseCase(
  name: 'Tipografia',
  type: TypographyFoundation,
  path: foundationsPath,
  designLink: _styleGuide,
)
Widget typographyFoundation(BuildContext context) =>
    const TypographyFoundation();

@UseCase(
  name: 'Raios',
  type: RadiusFoundation,
  path: foundationsPath,
  designLink: _styleGuide,
)
Widget radiusFoundation(BuildContext context) => const RadiusFoundation();

@UseCase(
  name: 'Espaçamento',
  type: SpacingFoundation,
  path: foundationsPath,
  designLink: _styleGuide,
)
Widget spacingFoundation(BuildContext context) => const SpacingFoundation();

@UseCase(
  name: 'Ícones',
  type: IconFoundation,
  path: foundationsPath,
  designLink: '${figmaNode}2004-5',
)
Widget iconFoundation(BuildContext context) => const IconFoundation();
