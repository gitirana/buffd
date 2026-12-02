import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/core/design_system/patterns/achievement_badge.dart';
import 'package:buffd_flutter/core/design_system/patterns/activity_item.dart';
import 'package:buffd_flutter/core/design_system/patterns/empty_state.dart';
import 'package:buffd_flutter/core/design_system/patterns/now_playing_card.dart';
import 'package:buffd_flutter/core/design_system/patterns/section_header.dart';
import 'package:buffd_flutter/core/design_system/patterns/skeleton.dart';
import 'package:buffd_widgetbook/catalog.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart';

Widget _mobile(Widget child) => CatalogFrame(
  child: SizedBox(width: mobileWidth, child: child),
);

@UseCase(
  name: 'Título e ação',
  type: SectionHeader,
  path: patternsPath,
  designLink: '${figmaNode}2008-21',
)
Widget sectionHeader(BuildContext context) {
  final showAction = context.knobs.boolean(
    label: 'Mostrar ação',
    initialValue: true,
  );
  return _mobile(
    SectionHeader(
      title: context.knobs.string(
        label: 'Título',
        initialValue: 'Reviews dos amigos',
      ),
      actionLabel: showAction
          ? context.knobs.string(label: 'Ação', initialValue: 'Ver tudo')
          : null,
      onAction: () {},
    ),
  );
}

@UseCase(
  name: 'Tipos',
  type: AchievementBadge,
  path: patternsPath,
  designLink: '${figmaNode}2018-115',
)
Widget achievementBadges(BuildContext context) {
  final label = context.knobs.string(label: 'Quantidade', initialValue: '+12');
  return CatalogFrame(
    child: CatalogRow(
      children: [
        const AchievementBadge.icon(),
        AchievementBadge.count(label),
        AchievementBadge.total(label),
      ],
    ),
  );
}

@UseCase(
  name: 'Jogo em andamento',
  type: NowPlayingCard,
  path: patternsPath,
  designLink: '${figmaNode}2008-28',
)
Widget nowPlayingCard(BuildContext context) {
  final showAchievements = context.knobs.boolean(
    label: 'Mostrar medalhas',
    initialValue: true,
  );
  final progress = context.knobs.double.slider(
    label: 'Progresso',
    initialValue: 62,
    max: 100,
    divisions: 100,
  );
  return _mobile(
    NowPlayingCard(
      label: 'Jogando agora',
      title: context.knobs.string(
        label: 'Título',
        initialValue: 'Ecos de Vidro',
      ),
      meta: context.knobs.string(
        label: 'Meta',
        initialValue: 'PC · 18 h jogadas',
      ),
      progress: progress / 100,
      progressLabel: '${progress.round()}% da campanha',
      logLabel: 'Registrar sessão',
      onLog: () {},
      beatenLabel: 'Zerei',
      onBeaten: () {},
      achievements: showAchievements ? '+12' : null,
    ),
  );
}

@UseCase(
  name: 'Atividade',
  type: ActivityItem,
  path: patternsPath,
  designLink: '${figmaNode}2008-69',
)
Widget activityItem(BuildContext context) {
  final showGame = context.knobs.boolean(
    label: 'Mostrar jogo',
    initialValue: true,
  );
  final showRating = context.knobs.boolean(
    label: 'Mostrar nota',
    initialValue: true,
  );
  final showReview = context.knobs.boolean(
    label: 'Mostrar review',
    initialValue: true,
  );
  return _mobile(
    ActivityItem(
      avatarInitials: 'LM',
      action: context.knobs.string(label: 'Ação', initialValue: 'Lia avaliou'),
      game: showGame ? 'Fazendinha Pixel' : null,
      time: context.knobs.string(label: 'Tempo', initialValue: '2 h'),
      rating: showRating ? 4.5 : null,
      review: showReview
          ? 'Joguei a noite inteira. O ciclo de colheita vicia demais e a '
                'trilha é linda.'
          : null,
      likes: '24',
      comments: '3',
    ),
  );
}

@UseCase(
  name: 'Estado vazio',
  type: EmptyState,
  path: patternsPath,
  designLink: '${figmaNode}2008-123',
)
Widget emptyState(BuildContext context) {
  final showAction = context.knobs.boolean(
    label: 'Mostrar ação',
    initialValue: true,
  );
  final icon = context.knobs.object.dropdown(
    label: 'Ícone',
    options: AppIcons.all.keys.toList(),
    initialOption: 'gamepad',
  );
  return _mobile(
    EmptyState(
      icon: AppIcons.all[icon]!,
      title: context.knobs.string(
        label: 'Título',
        initialValue: 'Registre seu primeiro jogo',
      ),
      description: context.knobs.string(
        label: 'Descrição',
        initialValue:
            'Busque um jogo que você está jogando e registre a primeira '
            'sessão. Leva três toques.',
      ),
      actionLabel: showAction ? 'Buscar jogo' : null,
      actionIcon: AppIcons.search,
      onAction: () {},
    ),
  );
}

@UseCase(
  name: 'Formas',
  type: Skeleton,
  path: patternsPath,
  designLink: '${figmaNode}2009-90',
)
Widget skeletons(BuildContext context) => _mobile(
  const CatalogColumn(
    children: [
      Skeleton(),
      Skeleton(shape: SkeletonShape.block),
      CatalogRow(
        children: [
          Skeleton(shape: SkeletonShape.circle),
          Skeleton(shape: SkeletonShape.cover),
        ],
      ),
    ],
  ),
);
