import 'package:buffd_flutter/core/design_system/components/app_avatar.dart';
import 'package:buffd_flutter/core/design_system/components/app_progress_bar.dart';
import 'package:buffd_flutter/core/design_system/components/game_badge.dart';
import 'package:buffd_flutter/core/design_system/components/rating_stars.dart';
import 'package:buffd_flutter/core/design_system/components/status_chip.dart';
import 'package:buffd_widgetbook/catalog.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart';

@UseCase(
  name: 'Todos os status',
  type: StatusChip,
  path: componentsPath,
  designLink: '${figmaNode}14-61',
)
Widget statusChips(BuildContext context) => CatalogFrame(
  child: CatalogRow(
    children: [
      for (final MapEntry(key: status, value: label) in statusLabels.entries)
        StatusChip(status: status, label: label),
    ],
  ),
);

@UseCase(
  name: 'XP, Streak e Coins',
  type: GameBadge,
  path: componentsPath,
  designLink: '${figmaNode}14-78',
)
Widget gameBadges(BuildContext context) {
  final value = context.knobs.int.input(label: 'Valor', initialValue: 1240);
  return CatalogFrame(
    child: CatalogRow(
      children: [
        for (final type in GameBadgeType.values)
          GameBadge(type: type, value: value),
      ],
    ),
  );
}

@UseCase(
  name: 'Tamanhos e moldura',
  type: AppAvatar,
  path: componentsPath,
  designLink: '${figmaNode}14-94',
)
Widget avatars(BuildContext context) {
  final initials = context.knobs.string(label: 'Iniciais', initialValue: 'LM');
  return CatalogFrame(
    child: CatalogColumn(
      children: [
        for (final frame in AppAvatarFrame.values)
          CatalogRow(
            children: [
              for (final size in AppAvatarSize.values)
                AppAvatar(initials: initials, size: size, frame: frame),
            ],
          ),
      ],
    ),
  );
}

@UseCase(
  name: 'Preenchimentos',
  type: Star,
  path: componentsPath,
  designLink: '${figmaNode}2004-108',
)
Widget stars(BuildContext context) => CatalogFrame(
  child: CatalogRow(
    children: [for (final fill in StarFill.values) Star(fill: fill)],
  ),
);

@UseCase(
  name: 'Nota',
  type: RatingStars,
  path: componentsPath,
  designLink: '${figmaNode}2004-109',
)
Widget ratingStars(BuildContext context) => CatalogFrame(
  child: RatingStars(
    value: context.knobs.double.slider(
      label: 'Nota',
      initialValue: 4.5,
      max: RatingStars.maxValue.toDouble(),
      divisions: RatingStars.maxValue * 2,
    ),
    showValue: context.knobs.boolean(label: 'Mostrar nota', initialValue: true),
  ),
);

@UseCase(
  name: 'Progresso',
  type: AppProgressBar,
  path: componentsPath,
  designLink: '${figmaNode}2004-144',
)
Widget progressBar(BuildContext context) => CatalogFrame(
  child: SizedBox(
    width: mobileWidth,
    child: AppProgressBar(
      value: context.knobs.double.slider(
        label: 'Progresso',
        initialValue: 0.6,
        max: 1,
        divisions: 20,
      ),
    ),
  ),
);
