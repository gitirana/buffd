import 'package:buffd_flutter/core/design_system/components/game_badge.dart';
import 'package:buffd_flutter/core/design_system/patterns/app_filter_chip.dart';
import 'package:buffd_flutter/core/design_system/patterns/app_stepper.dart';
import 'package:buffd_flutter/core/design_system/patterns/app_tooltip.dart';
import 'package:buffd_flutter/core/design_system/patterns/favorite_toggle.dart';
import 'package:buffd_flutter/core/design_system/patterns/selection_row.dart';
import 'package:buffd_widgetbook/catalog.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart';

const _platforms = ['PC', 'PlayStation', 'Xbox', 'Switch', 'Mobile'];
const _statuses = {
  'Quero jogar': 'Fica na sua lista para depois',
  'Jogando': 'Aparece no Início e conta para o status automático',
  'Zerado': 'Conta para o seu perfil e para as conquistas',
};
const _tooltipText =
    'Pontos que você ganha ao registrar, avaliar e zerar jogos. Contam para '
    'as ligas da semana.';

@UseCase(
  name: 'Seleção',
  type: AppFilterChip,
  path: patternsPath,
  designLink: '${figmaNode}2009-98',
)
Widget filterChips(BuildContext context) {
  final selected = <String>{'PC'};
  return CatalogFrame(
    child: StatefulBuilder(
      builder: (context, setState) => CatalogRow(
        children: [
          for (final platform in _platforms)
            AppFilterChip(
              label: platform,
              selected: selected.contains(platform),
              onSelected: (value) => setState(
                () =>
                    value ? selected.add(platform) : selected.remove(platform),
              ),
            ),
        ],
      ),
    ),
  );
}

@UseCase(
  name: 'Lista',
  type: SelectionRow,
  path: patternsPath,
  designLink: '${figmaNode}2009-113',
)
Widget selectionRows(BuildContext context) {
  final showDescription = context.knobs.boolean(
    label: 'Mostrar descrição',
    initialValue: true,
  );
  var current = 'Jogando';
  return CatalogFrame(
    child: SizedBox(
      width: mobileWidth,
      child: StatefulBuilder(
        builder: (context, setState) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final MapEntry(key: label, value: description)
                in _statuses.entries)
              SelectionRow(
                label: label,
                description: showDescription ? description : null,
                selected: current == label,
                onTap: () => setState(() => current = label),
              ),
          ],
        ),
      ),
    ),
  );
}

@UseCase(
  name: 'Horas jogadas',
  type: AppStepper,
  path: patternsPath,
  designLink: '${figmaNode}2009-117',
)
Widget stepper(BuildContext context) {
  var hours = 2;
  return CatalogFrame(
    child: SizedBox(
      width: mobileWidth,
      child: StatefulBuilder(
        builder: (context, setState) => AppStepper(
          value: '$hours h',
          decrementLabel: 'Menos uma hora',
          incrementLabel: 'Mais uma hora',
          onDecrement: hours == 0 ? null : () => setState(() => hours--),
          onIncrement: () => setState(() => hours++),
        ),
      ),
    ),
  );
}

@UseCase(
  name: 'Balão',
  type: AppTooltip,
  path: patternsPath,
  designLink: '${figmaNode}2018-86',
)
Widget tooltipView(BuildContext context) => CatalogFrame(
  child: AppTooltipView(
    title: context.knobs.stringOrNull(label: 'Título', initialValue: 'XP'),
    message: context.knobs.string(label: 'Texto', initialValue: _tooltipText),
  ),
);

@UseCase(
  name: 'Toque longo ou hover',
  type: AppTooltip,
  path: patternsPath,
  designLink: '${figmaNode}2018-86',
)
Widget tooltipTrigger(BuildContext context) => const CatalogFrame(
  child: AppTooltip(
    title: 'XP',
    message: _tooltipText,
    child: GameBadge(type: GameBadgeType.xp, value: 1250),
  ),
);

@UseCase(
  name: 'Alternar',
  type: FavoriteToggle,
  path: patternsPath,
  designLink: '${figmaNode}2018-104',
)
Widget favoriteToggle(BuildContext context) {
  var favorite = false;
  return CatalogFrame(
    child: StatefulBuilder(
      builder: (context, setState) => FavoriteToggle(
        value: favorite,
        onChanged: (value) => setState(() => favorite = value),
        label: 'Favoritar',
        selectedLabel: 'Favorito',
      ),
    ),
  );
}
