import 'package:buffd_flutter/core/design_system/components/tap_target.dart';
import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_typography.g.dart';
import 'package:material_ui/material_ui.dart';

enum AppTextFieldKind { text, search }

enum AppTextFieldState { normal, focused, error, disabled }

class AppTextField extends StatefulWidget {
  const AppTextField({
    this.kind = AppTextFieldKind.text,
    this.label,
    this.hint,
    this.helper,
    this.error,
    this.controller,
    this.onChanged,
    this.onSubmitted,
    this.enabled = true,
    this.width = AppSizes.textFieldWidth,
    super.key,
  });

  final AppTextFieldKind kind;
  final String? label;
  final String? hint;
  final String? helper;
  final String? error;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool enabled;
  final double? width;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _focusNode
      ..removeListener(_onFocusChange)
      ..dispose();
    super.dispose();
  }

  void _onFocusChange() => setState(() {});

  AppTextFieldState get _state {
    if (!widget.enabled) return AppTextFieldState.disabled;
    if (widget.error != null) return AppTextFieldState.error;
    if (_focusNode.hasFocus) return AppTextFieldState.focused;
    return AppTextFieldState.normal;
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final state = _state;
    return MergeSemantics(
      child: AppTextFieldView(
        kind: widget.kind,
        state: state,
        label: widget.label,
        helper: widget.error ?? widget.helper,
        width: widget.width,
        child: TextField(
          controller: widget.controller,
          focusNode: _focusNode,
          enabled: widget.enabled,
          onChanged: widget.onChanged,
          onSubmitted: widget.onSubmitted,
          cursorColor: tokens.colorPrimaryDefault,
          style: AppTextFieldView.valueStyle(tokens, state),
          decoration: InputDecoration.collapsed(
            hintText: widget.hint,
            hintStyle: AppTypography.typographyBodyDefault(
              tokens,
            ).copyWith(color: tokens.colorTextSecondary),
          ),
        ),
      ),
    );
  }
}

class AppTextFieldView extends StatelessWidget {
  const AppTextFieldView({
    required this.child,
    this.kind = AppTextFieldKind.text,
    this.state = AppTextFieldState.normal,
    this.label,
    this.helper,
    this.width = AppSizes.textFieldWidth,
    super.key,
  });

  final Widget child;
  final AppTextFieldKind kind;
  final AppTextFieldState state;
  final String? label;
  final String? helper;
  final double? width;

  static TextStyle valueStyle(AppTokens tokens, AppTextFieldState state) =>
      AppTypography.typographyBodyDefault(tokens).copyWith(
        color: state == AppTextFieldState.disabled
            ? tokens.colorTextDisabled
            : tokens.colorTextPrimary,
      );

  bool get _disabled => state == AppTextFieldState.disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final focusedBorder =
        state == AppTextFieldState.focused || state == AppTextFieldState.error;
    final borderWidth = focusedBorder
        ? AppSizes.borderFocused
        : AppSizes.borderDefault;
    return SizedBox(
      width: width,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.spacingXs,
        children: [
          if (label != null)
            Text(
              label!,
              style: AppTypography.typographyLabel(
                tokens,
              ).copyWith(color: _secondaryText(tokens)),
            ),
          TapTarget(
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.spacingLg - borderWidth,
                vertical: AppSpacing.spacingMd - borderWidth,
              ),
              decoration: BoxDecoration(
                color: _disabled
                    ? tokens.colorBgSurface
                    : tokens.colorBgSurfaceAlt,
                borderRadius: BorderRadius.circular(tokens.radiusMd),
                border: Border.all(
                  color: _borderColor(tokens),
                  width: borderWidth,
                ),
              ),
              child: Row(
                spacing: AppSpacing.spacingSm,
                children: [
                  if (kind == AppTextFieldKind.search)
                    Icon(
                      AppIcons.search,
                      size: AppSizes.iconSm,
                      color: _disabled
                          ? tokens.colorTextDisabled
                          : tokens.colorTextSecondary,
                    ),
                  Expanded(
                    child: DefaultTextStyle.merge(
                      style: valueStyle(tokens, state),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      child: child,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (helper != null)
            Text(
              helper!,
              style: AppTypography.typographyCaption(
                tokens,
              ).copyWith(color: _helperColor(tokens)),
            ),
        ],
      ),
    );
  }

  Color _secondaryText(AppTokens tokens) =>
      _disabled ? tokens.colorTextDisabled : tokens.colorTextSecondary;

  Color _helperColor(AppTokens tokens) => state == AppTextFieldState.error
      ? tokens.colorStatusDangerText
      : _secondaryText(tokens);

  Color _borderColor(AppTokens tokens) => switch (state) {
    AppTextFieldState.focused => tokens.colorPrimaryDefault,
    AppTextFieldState.error => tokens.colorStatusDanger,
    _ => tokens.colorBorderDefault,
  };
}
