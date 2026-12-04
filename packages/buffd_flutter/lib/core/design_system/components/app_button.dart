import 'package:buffd_flutter/core/design_system/components/tap_target.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:material_ui/material_ui.dart';

enum AppButtonVariant { primary, secondary, ghost, danger }

enum AppButtonSize { medium, small }

enum AppButtonState { normal, pressed, disabled }

class AppButton extends StatefulWidget {
  const AppButton({
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.size = AppButtonSize.medium,
    this.icon,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final AppButtonSize size;
  final IconData? icon;

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  bool _pressed = false;

  bool get _enabled => widget.onPressed != null;

  AppButtonState get _state {
    if (!_enabled) return AppButtonState.disabled;
    return _pressed ? AppButtonState.pressed : AppButtonState.normal;
  }

  void _setPressed(bool pressed) {
    if (_enabled && pressed != _pressed) setState(() => _pressed = pressed);
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final scale = _pressed && !reduceMotion ? AppSizes.pressedScale : 1.0;
    return Semantics(
      button: true,
      enabled: _enabled,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: _enabled ? (_) => _setPressed(true) : null,
        onTapUp: _enabled ? (_) => _setPressed(false) : null,
        onTapCancel: _enabled ? () => _setPressed(false) : null,
        onTap: widget.onPressed,
        child: TapTarget(
          child: AnimatedScale(
            scale: scale,
            duration: _pressed
                ? AppSizes.pressDuration
                : AppSizes.releaseDuration,
            curve: Curves.easeOut,
            child: AppButtonView(
              label: widget.label,
              variant: widget.variant,
              size: widget.size,
              state: _state,
              icon: widget.icon,
            ),
          ),
        ),
      ),
    );
  }
}

class AppButtonView extends StatelessWidget {
  const AppButtonView({
    required this.label,
    this.variant = AppButtonVariant.primary,
    this.size = AppButtonSize.medium,
    this.state = AppButtonState.normal,
    this.icon,
    super.key,
  });

  final String label;
  final AppButtonVariant variant;
  final AppButtonSize size;
  final AppButtonState state;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final foreground = _foreground(tokens);
    final isMedium = size == AppButtonSize.medium;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMedium ? AppSpacing.spacingXl : AppSpacing.spacingLg,
        vertical: isMedium ? AppSpacing.spacingMd : AppSpacing.spacingSm,
      ),
      decoration: BoxDecoration(
        color: _background(tokens),
        borderRadius: BorderRadius.circular(tokens.radiusMd),
        border: _border(tokens),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: AppSpacing.spacingSm,
        children: [
          if (icon != null)
            Icon(
              icon,
              size: isMedium ? AppSizes.iconSm : AppSizes.iconXs,
              color: foreground,
            ),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: _textStyle(tokens).copyWith(color: foreground),
            ),
          ),
        ],
      ),
    );
  }

  TextStyle _textStyle(AppTokens tokens) => size == AppButtonSize.medium
      ? AppTypography.typographyBodyStrong(tokens)
      : AppTypography.typographyLabel(tokens);

  Color _foreground(AppTokens tokens) => switch ((variant, state)) {
    (_, AppButtonState.disabled) => tokens.colorTextDisabled,
    (AppButtonVariant.primary, _) => tokens.colorPrimaryOn,
    (AppButtonVariant.danger, AppButtonState.pressed) =>
      tokens.colorTintDangerText,
    (AppButtonVariant.danger, _) => tokens.colorStatusOnDanger,
    _ => tokens.colorPrimaryText,
  };

  Color? _background(AppTokens tokens) => switch ((variant, state)) {
    (AppButtonVariant.primary, AppButtonState.normal) =>
      tokens.colorPrimaryDefault,
    (AppButtonVariant.primary, AppButtonState.pressed) =>
      tokens.colorPrimaryHover,
    (AppButtonVariant.primary, AppButtonState.disabled) =>
      tokens.colorBgSurfaceAlt,
    (AppButtonVariant.danger, AppButtonState.normal) =>
      tokens.colorStatusDanger,
    (AppButtonVariant.danger, AppButtonState.pressed) =>
      tokens.colorTintDangerBg,
    (AppButtonVariant.danger, AppButtonState.disabled) =>
      tokens.colorBgSurfaceAlt,
    (_, AppButtonState.pressed) => tokens.colorPrimarySubtle,
    _ => null,
  };

  Border? _border(AppTokens tokens) {
    if (variant != AppButtonVariant.secondary) return null;
    return Border.all(
      color: state == AppButtonState.disabled
          ? tokens.colorBorderDefault
          : tokens.colorPrimaryDefault,
      width: AppSizes.borderButton,
    );
  }
}
