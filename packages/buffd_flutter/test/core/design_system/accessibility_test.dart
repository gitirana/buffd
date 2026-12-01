import 'dart:math' as math;

import 'package:buffd_flutter/core/design_system/components/app_avatar.dart';
import 'package:buffd_flutter/core/design_system/components/app_button.dart';
import 'package:buffd_flutter/core/design_system/components/app_navigation.dart';
import 'package:buffd_flutter/core/design_system/components/app_progress_bar.dart';
import 'package:buffd_flutter/core/design_system/components/app_sheet.dart';
import 'package:buffd_flutter/core/design_system/components/app_text_field.dart';
import 'package:buffd_flutter/core/design_system/components/app_toast.dart';
import 'package:buffd_flutter/core/design_system/components/game_badge.dart';
import 'package:buffd_flutter/core/design_system/components/game_card.dart';
import 'package:buffd_flutter/core/design_system/components/game_cover.dart';
import 'package:buffd_flutter/core/design_system/components/rating_stars.dart';
import 'package:buffd_flutter/core/design_system/components/status_chip.dart';
import 'package:buffd_flutter/core/design_system/components/top_bar.dart';
import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/core/design_system/patterns/achievement_badge.dart';
import 'package:buffd_flutter/core/design_system/patterns/activity_item.dart';
import 'package:buffd_flutter/core/design_system/patterns/app_filter_chip.dart';
import 'package:buffd_flutter/core/design_system/patterns/app_stepper.dart';
import 'package:buffd_flutter/core/design_system/patterns/app_tooltip.dart';
import 'package:buffd_flutter/core/design_system/patterns/empty_state.dart';
import 'package:buffd_flutter/core/design_system/patterns/favorite_toggle.dart';
import 'package:buffd_flutter/core/design_system/patterns/now_playing_card.dart';
import 'package:buffd_flutter/core/design_system/patterns/section_header.dart';
import 'package:buffd_flutter/core/design_system/patterns/selection_row.dart';
import 'package:buffd_flutter/core/design_system/patterns/skeleton.dart';
import 'package:buffd_flutter/core/design_system/theme/app_theme.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const _mobile = Size(393, 852);
const _destinations = [
  NavDestination(icon: AppIcons.home, label: 'Início'),
  NavDestination(icon: AppIcons.search, label: 'Buscar'),
  NavDestination(icon: AppIcons.library, label: 'Biblioteca'),
  NavDestination(icon: AppIcons.user, label: 'Perfil'),
];

void _noop() {}

void _noopValue(Object? _) {}

final Map<String, Widget> _catalog = {
  'Button': const AppButton(label: 'Salvar', onPressed: _noop),
  'Button small': const AppButton(
    label: 'Salvar',
    size: AppButtonSize.small,
    onPressed: _noop,
  ),
  'TextField': const AppTextField(label: 'Nome', hint: 'Seu nome'),
  'TextField search': const AppTextField(
    kind: AppTextFieldKind.search,
    hint: 'Buscar jogos',
  ),
  'StatusChip': const StatusChip(status: GameStatus.playing, label: 'Jogando'),
  'GameBadge': const GameBadge(
    type: GameBadgeType.xp,
    value: 120,
    semanticLabel: '120 XP',
  ),
  'Avatar': const AppAvatar(initials: 'LM', semanticLabel: 'Lia Martins'),
  'RatingStars': const RatingStars(value: 4.5, semanticLabel: 'Nota 4,5'),
  'ProgressBar': const AppProgressBar(value: 0.6, semanticLabel: 'Progresso'),
  'GameCover': const GameCover(semanticLabel: 'Capa de Ecos de Vidro'),
  'GameCard': const GameCard(
    title: 'Ecos de Vidro',
    meta: 'PC · 18 h jogadas',
    status: StatusChip(status: GameStatus.playing, label: 'Jogando'),
    onTap: _noop,
  ),
  'NavItem': const NavItem(icon: AppIcons.home, label: 'Início', onTap: _noop),
  'BottomNavigation': const AppBottomNavigation(
    destinations: _destinations,
    currentIndex: 0,
    onSelected: _noopValue,
  ),
  'SideNavigation': const SizedBox(
    height: 480,
    child: AppSideNavigation(
      destinations: _destinations,
      currentIndex: 0,
      onSelected: _noopValue,
    ),
  ),
  'TopBar main': const AppTopBar.main(
    title: 'Buffd',
    onThemeToggle: _noop,
    themeToggleLabel: 'Trocar tema',
    onNotifications: _noop,
    notificationsLabel: 'Notificações',
    avatarInitials: 'LM',
    onAvatar: _noop,
    avatarLabel: 'Perfil',
  ),
  'TopBar back': const AppTopBar.back(
    title: 'Detalhes',
    onBack: _noop,
    backLabel: 'Voltar',
    onMore: _noop,
    moreLabel: 'Mais opções',
  ),
  'Toast': const AppToast(
    type: AppToastType.success,
    message: 'Registro salvo',
    actionLabel: 'Desfazer',
    onAction: _noop,
  ),
  'Sheet': const AppSheet(
    title: 'Registrar',
    closeLabel: 'Fechar',
    onClose: _noop,
    child: StatusChip(status: GameStatus.playing, label: 'Jogando'),
  ),
  'SectionHeader': const SectionHeader(
    title: 'Reviews dos amigos',
    actionLabel: 'Ver tudo',
    onAction: _noop,
  ),
  'AchievementBadge': const Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      AchievementBadge.icon(semanticLabel: 'Medalha'),
      AchievementBadge.count('+12', semanticLabel: 'Mais 12 medalhas'),
      AchievementBadge.total('+12', semanticLabel: '12 medalhas'),
    ],
  ),
  'NowPlayingCard': const NowPlayingCard(
    label: 'Jogando agora',
    title: 'Ecos de Vidro',
    meta: 'PC · 18 h jogadas',
    progress: 0.62,
    progressLabel: '62% da campanha',
    logLabel: 'Registrar sessão',
    onLog: _noop,
    beatenLabel: 'Zerei',
    onBeaten: _noop,
    achievements: '+12',
    achievementsLabel: '12 medalhas',
  ),
  'ActivityItem': const ActivityItem(
    avatarInitials: 'LM',
    action: 'Lia avaliou',
    game: 'Fazendinha Pixel',
    time: '2 h',
    rating: 4.5,
    ratingLabel: 'Nota 4,5',
    review: 'Joguei a noite inteira.',
    likes: '24',
    likesLabel: '24 curtidas',
    comments: '3',
    commentsLabel: '3 comentários',
  ),
  'EmptyState': const EmptyState(
    title: 'Registre seu primeiro jogo',
    description: 'Busque um jogo e registre a primeira sessão.',
    actionLabel: 'Buscar jogo',
    actionIcon: AppIcons.search,
    onAction: _noop,
  ),
  'Skeleton': Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      for (final shape in SkeletonShape.values) Skeleton(shape: shape),
    ],
  ),
  'FilterChip': const AppFilterChip(
    label: 'PC',
    selected: false,
    onSelected: _noopValue,
  ),
  'SelectionRow': const SelectionRow(
    label: 'Jogando',
    description: 'Aparece no Início',
    selected: true,
    onTap: _noop,
  ),
  'Stepper': const AppStepper(
    value: '2 h',
    decrementLabel: 'Menos uma hora',
    incrementLabel: 'Mais uma hora',
    onDecrement: _noop,
    onIncrement: _noop,
  ),
  'Tooltip': const AppTooltip(
    title: 'XP',
    message: 'Pontos de experiência',
    child: GameBadge(type: GameBadgeType.xp, value: 120, semanticLabel: 'XP'),
  ),
  'TooltipView': const AppTooltipView(
    title: 'XP',
    message: 'Pontos de experiência',
  ),
  'FavoriteToggle': const FavoriteToggle(
    value: false,
    onChanged: _noopValue,
    label: 'Favoritar',
    selectedLabel: 'Favorito',
  ),
};

Future<void> _pump(
  WidgetTester tester,
  Widget child, {
  AppTokens tokens = AppTokens.gamer,
  double textScale = 1,
  bool disableAnimations = false,
}) async {
  await tester.binding.setSurfaceSize(_mobile);
  addTearDown(() => tester.binding.setSurfaceSize(null));
  await tester.pumpWidget(
    MaterialApp(
      theme: buildAppTheme(tokens),
      home: Builder(
        builder: (context) => MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(textScale),
            disableAnimations: disableAnimations,
          ),
          child: Scaffold(
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Center(child: child),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

double _contrast(Color foreground, Color background) {
  final lighter = math.max(
    foreground.computeLuminance(),
    background.computeLuminance(),
  );
  final darker = math.min(
    foreground.computeLuminance(),
    background.computeLuminance(),
  );
  return (lighter + 0.05) / (darker + 0.05);
}

Map<String, (Color, Color)> _textPairs(AppTokens tokens) => {
  'text/primary on bg/canvas': (tokens.colorTextPrimary, tokens.colorBgCanvas),
  'text/primary on bg/surface': (
    tokens.colorTextPrimary,
    tokens.colorBgSurface,
  ),
  'text/primary on bg/surface-alt': (
    tokens.colorTextPrimary,
    tokens.colorBgSurfaceAlt,
  ),
  'text/primary on primary/subtle': (
    tokens.colorTextPrimary,
    tokens.colorPrimarySubtle,
  ),
  'text/secondary on bg/canvas': (
    tokens.colorTextSecondary,
    tokens.colorBgCanvas,
  ),
  'text/secondary on bg/surface': (
    tokens.colorTextSecondary,
    tokens.colorBgSurface,
  ),
  'text/secondary on bg/surface-alt': (
    tokens.colorTextSecondary,
    tokens.colorBgSurfaceAlt,
  ),
  'text/secondary on primary/subtle': (
    tokens.colorTextSecondary,
    tokens.colorPrimarySubtle,
  ),
  'primary/text on bg/canvas': (tokens.colorPrimaryText, tokens.colorBgCanvas),
  'primary/text on bg/surface': (
    tokens.colorPrimaryText,
    tokens.colorBgSurface,
  ),
  'primary/text on bg/surface-alt': (
    tokens.colorPrimaryText,
    tokens.colorBgSurfaceAlt,
  ),
  'primary/text on primary/subtle': (
    tokens.colorPrimaryText,
    tokens.colorPrimarySubtle,
  ),
  'primary/on on primary/default': (
    tokens.colorPrimaryOn,
    tokens.colorPrimaryDefault,
  ),
  'game/on on game/xp': (tokens.colorGameOn, tokens.colorGameXp),
  'bg/canvas on text/primary': (tokens.colorBgCanvas, tokens.colorTextPrimary),
  'tint/primary': (tokens.colorTintPrimaryText, tokens.colorTintPrimaryBg),
  'tint/secondary': (
    tokens.colorTintSecondaryText,
    tokens.colorTintSecondaryBg,
  ),
  'tint/success': (tokens.colorTintSuccessText, tokens.colorTintSuccessBg),
  'tint/warning': (tokens.colorTintWarningText, tokens.colorTintWarningBg),
  'tint/danger': (tokens.colorTintDangerText, tokens.colorTintDangerBg),
  'tint/xp': (tokens.colorTintXpText, tokens.colorTintXpBg),
  'status/success-text on bg/surface-alt': (
    tokens.colorStatusSuccessText,
    tokens.colorBgSurfaceAlt,
  ),
  'status/danger-text on bg/surface-alt': (
    tokens.colorStatusDangerText,
    tokens.colorBgSurfaceAlt,
  ),
};

const Map<(AppTokens, String), String> _pendingContrast = {
  (AppTokens.cozy, 'text/secondary on primary/subtle'):
      '4.498:1 in Cozy, waiting for the token adjustment in Figma',
};

void main() {
  for (final tokens in AppTokens.values) {
    group('AA text contrast in ${tokens.name}', () {
      for (final MapEntry(key: pair, value: (foreground, background))
          in _textPairs(tokens).entries) {
        test(
          pair,
          () => expect(
            _contrast(foreground, background),
            greaterThanOrEqualTo(4.5),
          ),
          skip: _pendingContrast[(tokens, pair)],
        );
      }
    });
  }

  for (final MapEntry(key: name, value: widget) in _catalog.entries) {
    group(name, () {
      testWidgets('labels every tappable element', (tester) async {
        final semantics = tester.ensureSemantics();
        await _pump(tester, widget);

        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        semantics.dispose();
      });

      testWidgets('has a touch area of at least 48 px', (tester) async {
        final semantics = tester.ensureSemantics();
        await _pump(tester, widget);

        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        semantics.dispose();
      });

      testWidgets('lays out with the text at 200%', (tester) async {
        await _pump(tester, widget, textScale: 2);

        expect(tester.takeException(), isNull);
      });

      testWidgets('settles without animation when reduced', (tester) async {
        await _pump(tester, widget, disableAnimations: true);

        final pressable = find.byWidgetPredicate(
          (candidate) =>
              candidate is GestureDetector && candidate.onTap != null,
        );
        if (pressable.evaluate().isNotEmpty) {
          final gesture = await tester.startGesture(
            tester.getCenter(pressable.first),
          );
          await tester.pump();
          expect(tester.binding.hasScheduledFrame, isFalse);
          await gesture.up();
        }
        await tester.pump();
        expect(tester.binding.hasScheduledFrame, isFalse);
      });
    });
  }
}
