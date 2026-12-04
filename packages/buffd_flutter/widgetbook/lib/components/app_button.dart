import 'package:buffd_flutter/core/design_system/components/app_button.dart';
import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_widgetbook/catalog.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart';

const _design = '${figmaNode}13-95';

Widget _variant(BuildContext context, AppButtonVariant variant) {
  final label = context.knobs.string(label: 'Rótulo', initialValue: 'Salvar');
  final withIcon = context.knobs.boolean(label: 'Ícone');
  final enabled = context.knobs.boolean(
    label: 'Habilitado',
    initialValue: true,
  );
  return CatalogFrame(
    child: CatalogRow(
      children: [
        for (final size in AppButtonSize.values)
          AppButton(
            label: label,
            variant: variant,
            size: size,
            icon: withIcon ? AppIcons.plus : null,
            onPressed: enabled ? () {} : null,
          ),
      ],
    ),
  );
}

@UseCase(
  name: 'Primary',
  type: AppButton,
  path: componentsPath,
  designLink: _design,
)
Widget primaryButton(BuildContext context) =>
    _variant(context, AppButtonVariant.primary);

@UseCase(
  name: 'Secondary',
  type: AppButton,
  path: componentsPath,
  designLink: _design,
)
Widget secondaryButton(BuildContext context) =>
    _variant(context, AppButtonVariant.secondary);

@UseCase(
  name: 'Ghost',
  type: AppButton,
  path: componentsPath,
  designLink: _design,
)
Widget ghostButton(BuildContext context) =>
    _variant(context, AppButtonVariant.ghost);

@UseCase(
  name: 'Danger',
  type: AppButton,
  path: componentsPath,
  designLink: _design,
)
Widget dangerButton(BuildContext context) =>
    _variant(context, AppButtonVariant.danger);

@UseCase(
  name: 'Estados',
  type: AppButton,
  path: componentsPath,
  designLink: _design,
)
Widget buttonStates(BuildContext context) => CatalogFrame(
  child: CatalogColumn(
    children: [
      for (final variant in AppButtonVariant.values)
        CatalogRow(
          children: [
            for (final state in AppButtonState.values)
              AppButtonView(label: state.name, variant: variant, state: state),
          ],
        ),
    ],
  ),
);
