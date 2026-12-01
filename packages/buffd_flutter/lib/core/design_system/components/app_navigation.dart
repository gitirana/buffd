import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:material_ui/material_ui.dart';

enum NavItemLayout { stacked, inline }

enum NavItemState { active, inactive }

class NavDestination {
  const NavDestination({required this.icon, required this.label});

  final IconData icon;
  final String label;
}

class NavItem extends StatelessWidget {
  const NavItem({
    required this.icon,
    required this.label,
    this.layout = NavItemLayout.stacked,
    this.state = NavItemState.inactive,
    this.onTap,
    super.key,
  });

  final IconData icon;
  final String label;
  final NavItemLayout layout;
  final NavItemState state;
  final VoidCallback? onTap;

  bool get _active => state == NavItemState.active;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final color = _active ? tokens.colorPrimaryText : tokens.colorTextSecondary;
    return Semantics(
      button: true,
      selected: _active,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minWidth: AppSizes.minTouchTarget,
            minHeight: AppSizes.minTouchTarget,
          ),
          child: layout == NavItemLayout.stacked
              ? _stacked(tokens, color)
              : _inline(tokens, color),
        ),
      ),
    );
  }

  Widget _stacked(AppTokens tokens, Color color) => Column(
    mainAxisSize: MainAxisSize.min,
    mainAxisAlignment: MainAxisAlignment.center,
    spacing: AppSpacing.spacing2xs,
    children: [
      Icon(icon, size: AppSizes.iconMd, color: color),
      Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: AppTypography.typographyCaption(tokens).copyWith(color: color),
      ),
    ],
  );

  Widget _inline(AppTokens tokens, Color color) => Container(
    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.spacingLg),
    alignment: Alignment.centerLeft,
    decoration: BoxDecoration(
      color: _active ? tokens.colorPrimarySubtle : null,
      borderRadius: BorderRadius.circular(tokens.radiusMd),
    ),
    child: Row(
      spacing: AppSpacing.spacingMd,
      children: [
        Icon(icon, size: AppSizes.iconMd, color: color),
        Expanded(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.typographyBodyStrong(
              tokens,
            ).copyWith(color: color),
          ),
        ),
      ],
    ),
  );
}

class AppBottomNavigation extends StatelessWidget {
  const AppBottomNavigation({
    required this.destinations,
    required this.currentIndex,
    this.onSelected,
    super.key,
  });

  final List<NavDestination> destinations;
  final int currentIndex;
  final ValueChanged<int>? onSelected;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: tokens.colorBgSurface,
        border: Border(
          top: BorderSide(
            color: tokens.colorBorderDefault,
            width: AppSizes.borderDefault,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.spacingSm),
          child: Row(
            children: [
              for (final (index, destination) in destinations.indexed)
                Expanded(
                  child: NavItem(
                    icon: destination.icon,
                    label: destination.label,
                    state: _stateOf(index, currentIndex),
                    onTap: onSelected == null ? null : () => onSelected!(index),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class AppSideNavigation extends StatelessWidget {
  const AppSideNavigation({
    required this.destinations,
    required this.currentIndex,
    this.onSelected,
    this.header,
    this.footer,
    super.key,
  });

  final List<NavDestination> destinations;
  final int currentIndex;
  final ValueChanged<int>? onSelected;
  final Widget? header;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Container(
      width: AppSizes.sideNavigationWidth,
      padding: const EdgeInsets.all(AppSpacing.spacingLg),
      decoration: BoxDecoration(
        color: tokens.colorBgSurface,
        border: Border(
          right: BorderSide(
            color: tokens.colorBorderDefault,
            width: AppSizes.borderDefault,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.spacingXs,
        children: [
          if (header != null)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.spacingLg),
              child: Align(alignment: Alignment.centerLeft, child: header),
            ),
          for (final (index, destination) in destinations.indexed)
            NavItem(
              icon: destination.icon,
              label: destination.label,
              layout: NavItemLayout.inline,
              state: _stateOf(index, currentIndex),
              onTap: onSelected == null ? null : () => onSelected!(index),
            ),
          if (footer != null) ...[const Spacer(), footer!],
        ],
      ),
    );
  }
}

NavItemState _stateOf(int index, int currentIndex) =>
    index == currentIndex ? NavItemState.active : NavItemState.inactive;
