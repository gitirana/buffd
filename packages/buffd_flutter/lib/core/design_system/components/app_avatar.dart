import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:material_ui/material_ui.dart';

enum AppAvatarSize { small, medium, large }

enum AppAvatarFrame { none, framed }

class AppAvatar extends StatelessWidget {
  const AppAvatar({
    required this.initials,
    this.size = AppAvatarSize.medium,
    this.frame = AppAvatarFrame.none,
    this.semanticLabel,
    super.key,
  });

  final String initials;
  final AppAvatarSize size;
  final AppAvatarFrame frame;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final diameter = _diameter;
    return Semantics(
      label: semanticLabel,
      image: true,
      excludeSemantics: semanticLabel != null,
      child: Container(
        width: diameter,
        height: diameter,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: tokens.colorPrimarySubtle,
          shape: BoxShape.circle,
          border: frame == AppAvatarFrame.framed
              ? Border.all(
                  color: tokens.colorAccentDefault,
                  width: AppSizes.borderAvatarFrame,
                )
              : null,
        ),
        child: Text(
          initials,
          maxLines: 1,
          overflow: TextOverflow.clip,
          style: _textStyle(tokens).copyWith(color: tokens.colorPrimaryText),
        ),
      ),
    );
  }

  double get _diameter => switch (size) {
    AppAvatarSize.small => AppSizes.avatarSmall,
    AppAvatarSize.medium => AppSizes.avatarMedium,
    AppAvatarSize.large => AppSizes.avatarLarge,
  };

  TextStyle _textStyle(AppTokens tokens) => switch (size) {
    AppAvatarSize.small => AppTypography.typographyCaption(tokens),
    AppAvatarSize.medium => AppTypography.typographyLabel(tokens),
    AppAvatarSize.large => AppTypography.typographyHeadingH3(tokens),
  };
}
