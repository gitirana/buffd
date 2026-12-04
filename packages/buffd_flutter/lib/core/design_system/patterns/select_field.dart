import 'package:buffd_flutter/core/design_system/components/app_text_field.dart';
import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:material_ui/material_ui.dart';

class SelectField extends StatelessWidget {
  const SelectField({
    required this.value,
    required this.onTap,
    this.label,
    this.open = false,
    this.width = AppSizes.textFieldWidth,
    super.key,
  });

  final String value;
  final VoidCallback? onTap;
  final String? label;
  final bool open;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final state = switch ((onTap, open)) {
      (null, _) => AppTextFieldState.disabled,
      (_, true) => AppTextFieldState.focused,
      _ => AppTextFieldState.normal,
    };
    return MergeSemantics(
      child: Semantics(
        button: true,
        expanded: open,
        enabled: onTap != null,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: AppTextFieldView(
            state: state,
            label: label,
            width: width,
            child: Row(
              spacing: AppSpacing.spacingSm,
              children: [
                Expanded(
                  child: Text(
                    value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextFieldView.valueStyle(tokens, state),
                  ),
                ),
                Icon(
                  AppIcons.chevronDown,
                  size: AppSizes.iconSm,
                  color: tokens.colorTextSecondary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
