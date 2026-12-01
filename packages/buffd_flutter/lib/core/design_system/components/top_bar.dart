import 'package:buffd_flutter/core/design_system/components/app_avatar.dart';
import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:material_ui/material_ui.dart';

enum AppTopBarKind { main, back }

class AppTopBar extends StatelessWidget implements PreferredSizeWidget {
  const AppTopBar.main({
    required this.title,
    this.showThemeToggle = true,
    this.showNotifications = true,
    this.showAvatar = true,
    this.onThemeToggle,
    this.themeToggleLabel,
    this.onNotifications,
    this.notificationsLabel,
    this.avatarInitials = '',
    this.onAvatar,
    super.key,
  }) : kind = AppTopBarKind.main,
       onBack = null,
       backLabel = null,
       onMore = null,
       moreLabel = null;

  const AppTopBar.back({
    required this.title,
    this.onBack,
    this.backLabel,
    this.onMore,
    this.moreLabel,
    super.key,
  }) : kind = AppTopBarKind.back,
       showThemeToggle = false,
       showNotifications = false,
       showAvatar = false,
       onThemeToggle = null,
       themeToggleLabel = null,
       onNotifications = null,
       notificationsLabel = null,
       avatarInitials = '',
       onAvatar = null;

  final AppTopBarKind kind;
  final String title;
  final bool showThemeToggle;
  final bool showNotifications;
  final bool showAvatar;
  final VoidCallback? onThemeToggle;
  final String? themeToggleLabel;
  final VoidCallback? onNotifications;
  final String? notificationsLabel;
  final String avatarInitials;
  final VoidCallback? onAvatar;
  final VoidCallback? onBack;
  final String? backLabel;
  final VoidCallback? onMore;
  final String? moreLabel;

  @override
  Size get preferredSize => Size.fromHeight(
    kind == AppTopBarKind.main
        ? AppSizes.topBarMainHeight
        : AppSizes.topBarBackHeight,
  );

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return ColoredBox(
      color: tokens.colorBgCanvas,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.spacingLg,
          vertical: AppSpacing.spacingMd,
        ),
        child: Row(
          spacing: AppSpacing.spacingMd,
          children: kind == AppTopBarKind.main
              ? _mainChildren(tokens)
              : _backChildren(tokens),
        ),
      ),
    );
  }

  List<Widget> _mainChildren(AppTokens tokens) => [
    _Title(title, AppTypography.typographyHeadingH1(tokens)),
    if (showThemeToggle)
      _TopBarAction(
        icon: tokens.brightness == Brightness.dark
            ? AppIcons.moon
            : AppIcons.sun,
        label: themeToggleLabel,
        onPressed: onThemeToggle,
      ),
    if (showNotifications)
      _TopBarAction(
        icon: AppIcons.bell,
        label: notificationsLabel,
        onPressed: onNotifications,
      ),
    if (showAvatar)
      GestureDetector(
        onTap: onAvatar,
        child: AppAvatar(initials: avatarInitials, size: AppAvatarSize.small),
      ),
  ];

  List<Widget> _backChildren(AppTokens tokens) => [
    _TopBarAction(
      icon: AppIcons.chevronLeft,
      label: backLabel,
      onPressed: onBack,
    ),
    _Title(title, AppTypography.typographyHeadingH3(tokens)),
    _TopBarAction(icon: AppIcons.dots, label: moreLabel, onPressed: onMore),
  ];
}

class _Title extends StatelessWidget {
  const _Title(this.text, this.style);

  final String text;
  final TextStyle style;

  @override
  Widget build(BuildContext context) => Expanded(
    child: Semantics(
      header: true,
      child: Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: style.copyWith(color: context.tokens.colorTextPrimary),
      ),
    ),
  );
}

class _TopBarAction extends StatelessWidget {
  const _TopBarAction({required this.icon, this.label, this.onPressed});

  final IconData icon;
  final String? label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    enabled: onPressed != null,
    label: label,
    excludeSemantics: true,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onPressed,
      child: Icon(
        icon,
        size: AppSizes.iconMd,
        color: context.tokens.colorTextPrimary,
      ),
    ),
  );
}
