import 'package:buffd_flutter/core/design_system/components/tap_target.dart';
import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:material_ui/material_ui.dart';

enum AppToastType { xp, success, error, info }

class AppToast extends StatelessWidget {
  const AppToast({
    required this.type,
    required this.message,
    this.amount,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  final AppToastType type;
  final String message;
  final String? amount;
  final String? actionLabel;
  final VoidCallback? onAction;

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> show(
    BuildContext context, {
    required AppToastType type,
    required String message,
    String? amount,
    String? actionLabel,
    VoidCallback? onAction,
    Duration duration = const Duration(seconds: 4),
  }) {
    final tokens = context.tokens;
    final messenger = ScaffoldMessenger.of(context)..hideCurrentSnackBar();
    return messenger.showSnackBar(
      SnackBar(
        backgroundColor: backgroundOf(type, tokens),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(tokens.radiusMd),
        ),
        elevation: 0,
        padding: EdgeInsets.zero,
        behavior: SnackBarBehavior.floating,
        duration: duration,
        content: AppToast(
          type: type,
          message: message,
          amount: amount,
          actionLabel: actionLabel,
          onAction: onAction == null
              ? null
              : () {
                  messenger.hideCurrentSnackBar();
                  onAction();
                },
        ),
      ),
    );
  }

  static Color backgroundOf(AppToastType type, AppTokens tokens) =>
      type == AppToastType.xp ? tokens.colorGameXp : tokens.colorBgSurfaceAlt;

  bool get _isXp => type == AppToastType.xp;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final foreground = _isXp ? tokens.colorGameOn : tokens.colorTextPrimary;
    return Semantics(
      liveRegion: true,
      container: true,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.spacingLg,
          vertical: AppSpacing.spacingMd,
        ),
        decoration: BoxDecoration(
          color: backgroundOf(type, tokens),
          borderRadius: BorderRadius.circular(tokens.radiusMd),
          border: _isXp
              ? null
              : Border.all(
                  color: tokens.colorBorderDefault,
                ),
        ),
        child: Row(
          spacing: AppSpacing.spacingMd,
          children: [
            Icon(_icon, size: AppSizes.iconSm, color: _iconColor(tokens)),
            Expanded(child: _content(tokens, foreground)),
            if (actionLabel != null) _action(tokens),
          ],
        ),
      ),
    );
  }

  Widget _content(AppTokens tokens, Color foreground) {
    final messageText = Text(
      message,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style:
          (_isXp
                  ? AppTypography.typographyBodyDefault(tokens)
                  : AppTypography.typographyBodyStrong(tokens))
              .copyWith(color: foreground),
    );
    if (!_isXp || amount == null) return messageText;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          amount!,
          style: AppTypography.typographyNumericStat(
            tokens,
          ).copyWith(color: foreground),
        ),
        messageText,
      ],
    );
  }

  Widget _action(AppTokens tokens) => Semantics(
    button: true,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onAction,
      child: TapTarget(
        child: Text(
          actionLabel!,
          style: AppTypography.typographyLabel(tokens).copyWith(
            color: _isXp ? tokens.colorGameOn : tokens.colorPrimaryText,
          ),
        ),
      ),
    ),
  );

  IconData get _icon => switch (type) {
    AppToastType.xp => AppIcons.bolt,
    AppToastType.success => AppIcons.check,
    AppToastType.error => AppIcons.x,
    AppToastType.info => AppIcons.bell,
  };

  Color _iconColor(AppTokens tokens) => switch (type) {
    AppToastType.xp => tokens.colorGameOn,
    AppToastType.success => tokens.colorStatusSuccessText,
    AppToastType.error => tokens.colorStatusDangerText,
    AppToastType.info => tokens.colorPrimaryText,
  };
}
