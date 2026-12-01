import 'package:buffd_flutter/core/design_system/components/game_card.dart';
import 'package:buffd_flutter/core/design_system/components/game_cover.dart';
import 'package:buffd_flutter/core/design_system/components/status_chip.dart';
import 'package:buffd_widgetbook/catalog.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart';

const _cardDesign = '${figmaNode}2005-56';

String? _coverUrl(BuildContext context) => context.knobs.stringOrNull(
  label: 'URL da capa',
  description: 'Vazio mostra o placeholder.',
);

@UseCase(
  name: 'Tamanhos',
  type: GameCover,
  path: componentsPath,
  designLink: '${figmaNode}2005-27',
)
Widget gameCovers(BuildContext context) {
  final url = _coverUrl(context);
  return CatalogFrame(
    child: CatalogRow(
      children: [
        for (final size in GameCoverSize.values)
          GameCover(url: url, size: size),
      ],
    ),
  );
}

Widget _card(BuildContext context, GameCardLayout layout) {
  final status = context.knobs.object.dropdown<GameStatus?>(
    label: 'Status',
    options: [null, ...GameStatus.values],
    initialOption: GameStatus.beaten,
    labelBuilder: (status) => statusLabels[status] ?? 'Nenhum',
  );
  final card = GameCard(
    layout: layout,
    title: context.knobs.string(
      label: 'Título',
      initialValue: 'Hollow Knight: Silksong',
    ),
    meta: context.knobs.string(label: 'Meta', initialValue: 'PC · 18 h'),
    coverUrl: _coverUrl(context),
    status: status == null
        ? null
        : StatusChip(status: status, label: statusLabels[status]!),
    platform: context.knobs.stringOrNull(
      label: 'Plataforma',
      initialValue: 'Switch',
      description: 'Aparece só com status Zerado ou 100%.',
    ),
    onTap: () {},
  );
  return CatalogFrame(
    child: layout == GameCardLayout.horizontal
        ? SizedBox(width: mobileWidth, child: card)
        : card,
  );
}

@UseCase(
  name: 'Horizontal',
  type: GameCard,
  path: componentsPath,
  designLink: _cardDesign,
)
Widget horizontalGameCard(BuildContext context) =>
    _card(context, GameCardLayout.horizontal);

@UseCase(
  name: 'Vertical',
  type: GameCard,
  path: componentsPath,
  designLink: _cardDesign,
)
Widget verticalGameCard(BuildContext context) =>
    _card(context, GameCardLayout.vertical);
