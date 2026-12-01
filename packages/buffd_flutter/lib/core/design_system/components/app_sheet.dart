import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:material_ui/material_ui.dart';

class AppSheet extends StatelessWidget {
  const AppSheet({
    required this.title,
    required this.child,
    this.onClose,
    this.closeLabel,
    super.key,
  });

  final String title;
  final Widget child;
  final VoidCallback? onClose;
  final String? closeLabel;

  static Future<T?> show<T>(
    BuildContext context, {
    required String title,
    required Widget child,
    String? closeLabel,
  }) => showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    backgroundColor: context.tokens.colorBgSurface,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(context.tokens.radiusLg),
      ),
    ),
    elevation: 0,
    builder: (sheetContext) => AppSheet(
      title: title,
      closeLabel: closeLabel,
      onClose: () => Navigator.of(sheetContext).pop(),
      child: child,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final radius = Radius.circular(tokens.radiusLg);
    return Container(
      decoration: BoxDecoration(
        color: tokens.colorBgSurface,
        borderRadius: BorderRadius.only(topLeft: radius, topRight: radius),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.spacingLg,
            AppSpacing.spacingSm,
            AppSpacing.spacingLg,
            AppSpacing.spacingLg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(child: _Handle(color: tokens.colorBorderStrong)),
              Row(
                children: [
                  Expanded(
                    child: Semantics(
                      header: true,
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.typographyHeadingH3(
                          tokens,
                        ).copyWith(color: tokens.colorTextPrimary),
                      ),
                    ),
                  ),
                  _CloseButton(label: closeLabel, onPressed: onClose),
                ],
              ),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

class _Handle extends StatelessWidget {
  const _Handle({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    width: AppSizes.sheetHandleWidth,
    height: AppSizes.sheetHandleHeight,
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(context.tokens.radiusFull),
    ),
  );
}

class _CloseButton extends StatelessWidget {
  const _CloseButton({this.label, this.onPressed});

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
      child: SizedBox.square(
        dimension: AppSizes.minTouchTarget,
        child: Align(
          alignment: Alignment.centerRight,
          child: Icon(
            AppIcons.x,
            size: AppSizes.iconMd,
            color: context.tokens.colorTextSecondary,
          ),
        ),
      ),
    ),
  );
}
