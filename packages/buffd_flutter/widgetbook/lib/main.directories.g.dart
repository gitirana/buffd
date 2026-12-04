// dart format width=80
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering

// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AppGenerator
// **************************************************************************

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:buffd_widgetbook/components/app_button.dart'
    as _buffd_widgetbook_components_app_button;
import 'package:buffd_widgetbook/components/app_text_field.dart'
    as _buffd_widgetbook_components_app_text_field;
import 'package:buffd_widgetbook/components/badges.dart'
    as _buffd_widgetbook_components_badges;
import 'package:buffd_widgetbook/components/feedback.dart'
    as _buffd_widgetbook_components_feedback;
import 'package:buffd_widgetbook/components/games.dart'
    as _buffd_widgetbook_components_games;
import 'package:buffd_widgetbook/components/navigation.dart'
    as _buffd_widgetbook_components_navigation;
import 'package:buffd_widgetbook/foundations/foundations.dart'
    as _buffd_widgetbook_foundations_foundations;
import 'package:buffd_widgetbook/patterns/account.dart'
    as _buffd_widgetbook_patterns_account;
import 'package:buffd_widgetbook/patterns/content.dart'
    as _buffd_widgetbook_patterns_content;
import 'package:buffd_widgetbook/patterns/inputs.dart'
    as _buffd_widgetbook_patterns_inputs;
import 'package:widgetbook/widgetbook.dart' as _widgetbook;

final directories = <_widgetbook.WidgetbookNode>[
  _widgetbook.WidgetbookCategory(
    name: 'Componentes',
    children: [
      _widgetbook.WidgetbookComponent(
        name: 'AppAvatar',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Tamanhos e moldura',
            builder: _buffd_widgetbook_components_badges.avatars,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=14-94',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'AppBottomNavigation',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Celular',
            builder: _buffd_widgetbook_components_navigation.bottomNavigation,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2006-34',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'AppButton',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Danger',
            builder: _buffd_widgetbook_components_app_button.dangerButton,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=13-95',
          ),
          _widgetbook.WidgetbookUseCase(
            name: 'Estados',
            builder: _buffd_widgetbook_components_app_button.buttonStates,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=13-95',
          ),
          _widgetbook.WidgetbookUseCase(
            name: 'Ghost',
            builder: _buffd_widgetbook_components_app_button.ghostButton,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=13-95',
          ),
          _widgetbook.WidgetbookUseCase(
            name: 'Primary',
            builder: _buffd_widgetbook_components_app_button.primaryButton,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=13-95',
          ),
          _widgetbook.WidgetbookUseCase(
            name: 'Secondary',
            builder: _buffd_widgetbook_components_app_button.secondaryButton,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=13-95',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'AppProgressBar',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Progresso',
            builder: _buffd_widgetbook_components_badges.progressBar,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2004-144',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'AppSheet',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Conteúdo',
            builder: _buffd_widgetbook_components_feedback.sheet,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2006-193',
          ),
          _widgetbook.WidgetbookUseCase(
            name: 'Exibir',
            builder: _buffd_widgetbook_components_feedback.showSheet,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2006-193',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'AppSideNavigation',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Web',
            builder: _buffd_widgetbook_components_navigation.sideNavigation,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2006-84',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'AppTextField',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Estados',
            builder:
                _buffd_widgetbook_components_app_text_field.textFieldStates,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=13-151',
          ),
          _widgetbook.WidgetbookUseCase(
            name: 'Search',
            builder: _buffd_widgetbook_components_app_text_field.searchField,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=13-151',
          ),
          _widgetbook.WidgetbookUseCase(
            name: 'Text',
            builder: _buffd_widgetbook_components_app_text_field.textField,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=13-151',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'AppToast',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Exibir',
            builder: _buffd_widgetbook_components_feedback.showToast,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2006-188',
          ),
          _widgetbook.WidgetbookUseCase(
            name: 'Tipos',
            builder: _buffd_widgetbook_components_feedback.toasts,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2006-188',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'AppTopBar',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Back',
            builder: _buffd_widgetbook_components_navigation.backTopBar,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2006-161',
          ),
          _widgetbook.WidgetbookUseCase(
            name: 'Main',
            builder: _buffd_widgetbook_components_navigation.mainTopBar,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2006-161',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'GameBadge',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'XP, Streak e Coins',
            builder: _buffd_widgetbook_components_badges.gameBadges,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=14-78',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'GameCard',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Horizontal',
            builder: _buffd_widgetbook_components_games.horizontalGameCard,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2005-56',
          ),
          _widgetbook.WidgetbookUseCase(
            name: 'Vertical',
            builder: _buffd_widgetbook_components_games.verticalGameCard,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2005-56',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'GameCover',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Tamanhos',
            builder: _buffd_widgetbook_components_games.gameCovers,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2005-27',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'NavItem',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Layouts e estados',
            builder: _buffd_widgetbook_components_navigation.navItems,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2006-30',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'RatingStars',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Nota',
            builder: _buffd_widgetbook_components_badges.ratingStars,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2004-109',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'Star',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Preenchimentos',
            builder: _buffd_widgetbook_components_badges.stars,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2004-108',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'StatusChip',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Todos os status',
            builder: _buffd_widgetbook_components_badges.statusChips,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=14-61',
          ),
        ],
      ),
    ],
  ),
  _widgetbook.WidgetbookCategory(
    name: 'Fundamentos',
    children: [
      _widgetbook.WidgetbookComponent(
        name: 'ColorFoundation',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Cores e tintas',
            builder: _buffd_widgetbook_foundations_foundations.colorFoundation,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2-4',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'IconFoundation',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Ícones',
            builder: _buffd_widgetbook_foundations_foundations.iconFoundation,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2004-5',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'RadiusFoundation',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Raios',
            builder: _buffd_widgetbook_foundations_foundations.radiusFoundation,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2-4',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'SpacingFoundation',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Espaçamento',
            builder:
                _buffd_widgetbook_foundations_foundations.spacingFoundation,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2-4',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'TypographyFoundation',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Tipografia',
            builder:
                _buffd_widgetbook_foundations_foundations.typographyFoundation,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2-4',
          ),
        ],
      ),
    ],
  ),
  _widgetbook.WidgetbookCategory(
    name: 'Padrões',
    children: [
      _widgetbook.WidgetbookComponent(
        name: 'AchievementBadge',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Tipos',
            builder: _buffd_widgetbook_patterns_content.achievementBadges,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2018-115',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'ActivityItem',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Atividade',
            builder: _buffd_widgetbook_patterns_content.activityItem,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2008-69',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'AppCheckbox',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Aceite',
            builder: _buffd_widgetbook_patterns_account.checkbox,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2111-112',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'AppFilterChip',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Seleção',
            builder: _buffd_widgetbook_patterns_inputs.filterChips,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2009-98',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'AppStepper',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Horas jogadas',
            builder: _buffd_widgetbook_patterns_inputs.stepper,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2009-117',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'AppSwitch',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Ligar e desligar',
            builder: _buffd_widgetbook_patterns_account.appSwitch,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2120-102',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'AppTabs',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Seguidores e seguindo',
            builder: _buffd_widgetbook_patterns_account.tabs,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2120-152',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'AppTooltip',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Balão',
            builder: _buffd_widgetbook_patterns_inputs.tooltipView,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2018-86',
          ),
          _widgetbook.WidgetbookUseCase(
            name: 'Toque longo ou hover',
            builder: _buffd_widgetbook_patterns_inputs.tooltipTrigger,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2018-86',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'Callout',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Tons',
            builder: _buffd_widgetbook_patterns_account.callouts,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2121-159',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'EmptyState',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Estado vazio',
            builder: _buffd_widgetbook_patterns_content.emptyState,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2008-123',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'FavoriteSlot',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Vazio e preenchido',
            builder: _buffd_widgetbook_patterns_account.favoriteSlots,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2121-143',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'FavoriteToggle',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Alternar',
            builder: _buffd_widgetbook_patterns_inputs.favoriteToggle,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2018-104',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'FileDropZone',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Importar CSV',
            builder: _buffd_widgetbook_patterns_account.fileDropZone,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2121-191',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'ListRow',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Configurações',
            builder: _buffd_widgetbook_patterns_account.listRows,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2120-141',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'NowPlayingCard',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Jogo em andamento',
            builder: _buffd_widgetbook_patterns_content.nowPlayingCard,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2008-28',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'PageIndicator',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Passos',
            builder: _buffd_widgetbook_patterns_account.pageIndicator,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2111-148',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'SectionHeader',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Título e ação',
            builder: _buffd_widgetbook_patterns_content.sectionHeader,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2008-21',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'SelectField',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Mapear coluna',
            builder: _buffd_widgetbook_patterns_account.selectField,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2121-207',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'SelectionRow',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Lista',
            builder: _buffd_widgetbook_patterns_inputs.selectionRows,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2009-113',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'Skeleton',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Formas',
            builder: _buffd_widgetbook_patterns_content.skeletons,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2009-90',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'SocialButton',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Provedores',
            builder: _buffd_widgetbook_patterns_account.socialButtons,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2111-132',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'StatItem',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Estatísticas do perfil',
            builder: _buffd_widgetbook_patterns_account.statItems,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2120-163',
          ),
        ],
      ),
      _widgetbook.WidgetbookComponent(
        name: 'UserRow',
        useCases: [
          _widgetbook.WidgetbookUseCase(
            name: 'Pessoa',
            builder: _buffd_widgetbook_patterns_account.userRow,
            designLink: 'https://www.figma.com/design/imr1avhPMD5t6eHMZzDX5N/Buffd?node-id=2121-115',
          ),
        ],
      ),
    ],
  ),
];
