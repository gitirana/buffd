import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:material_ui/material_ui.dart';

class AppTooltip extends StatelessWidget {
  const AppTooltip({
    required this.message,
    required this.child,
    this.title,
    super.key,
  });

  final String? title;
  final String message;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Tooltip(
      richMessage: tooltipSpan(tokens, title: title, message: message),
      constraints: const BoxConstraints(maxWidth: AppSizes.tooltipWidth),
      padding: balloonPadding,
      decoration: balloonDecoration(tokens),
      preferBelow: true,
      triggerMode: TooltipTriggerMode.longPress,
      waitDuration: AppSizes.tooltipHoverDelay,
      child: child,
    );
  }

  static const EdgeInsets balloonPadding = EdgeInsets.fromLTRB(
    AppSpacing.spacingMd,
    AppSpacing.spacingSm + AppSizes.tooltipArrowHeight,
    AppSpacing.spacingMd,
    AppSpacing.spacingSm,
  );

  static ShapeDecoration balloonDecoration(AppTokens tokens) => ShapeDecoration(
    color: tokens.colorTextPrimary,
    shape: BalloonBorder(radius: tokens.radiusMd),
  );

  static TextSpan tooltipSpan(
    AppTokens tokens, {
    required String message,
    String? title,
  }) {
    final color = tokens.colorBgCanvas;
    return TextSpan(
      children: [
        if (title != null)
          TextSpan(
            text: '$title\n',
            style: AppTypography.typographyBodyStrong(
              tokens,
            ).copyWith(color: color),
          ),
        TextSpan(
          text: message,
          style: AppTypography.typographyCaption(tokens).copyWith(color: color),
        ),
      ],
    );
  }
}

class AppTooltipView extends StatelessWidget {
  const AppTooltipView({required this.message, this.title, super.key});

  final String? title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Container(
      width: AppSizes.tooltipWidth,
      padding: AppTooltip.balloonPadding,
      decoration: AppTooltip.balloonDecoration(tokens),
      child: Text.rich(
        AppTooltip.tooltipSpan(tokens, title: title, message: message),
      ),
    );
  }
}

class BalloonBorder extends ShapeBorder {
  const BalloonBorder({required this.radius});

  final double radius;

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.zero;

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) =>
      getOuterPath(rect, textDirection: textDirection);

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    final body = Rect.fromLTRB(
      rect.left,
      rect.top + AppSizes.tooltipArrowHeight,
      rect.right,
      rect.bottom,
    );
    const halfArrow = AppSizes.tooltipArrowWidth / 2;
    return Path()
      ..addRRect(RRect.fromRectAndRadius(body, Radius.circular(radius)))
      ..moveTo(rect.center.dx - halfArrow, body.top)
      ..lineTo(rect.center.dx, rect.top)
      ..lineTo(rect.center.dx + halfArrow, body.top)
      ..close();
  }

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {}

  @override
  ShapeBorder scale(double t) => BalloonBorder(radius: radius * t);
}
