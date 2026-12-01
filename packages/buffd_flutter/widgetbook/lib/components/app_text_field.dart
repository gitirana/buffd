import 'package:buffd_flutter/core/design_system/components/app_text_field.dart';
import 'package:buffd_widgetbook/catalog.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart';

const _design = '${figmaNode}13-151';

@UseCase(
  name: 'Text',
  type: AppTextField,
  path: componentsPath,
  designLink: _design,
)
Widget textField(BuildContext context) {
  final error = context.knobs.boolean(label: 'Erro');
  return CatalogFrame(
    child: AppTextField(
      label: context.knobs.string(
        label: 'Rótulo',
        initialValue: 'Nome de usuário',
      ),
      hint: context.knobs.string(label: 'Dica', initialValue: 'seu_nome'),
      helper: context.knobs.string(
        label: 'Ajuda',
        initialValue: 'Aparece no seu perfil público.',
      ),
      error: error
          ? context.knobs.string(
              label: 'Mensagem de erro',
              initialValue: 'Esse nome já está em uso.',
            )
          : null,
      enabled: context.knobs.boolean(label: 'Habilitado', initialValue: true),
    ),
  );
}

@UseCase(
  name: 'Search',
  type: AppTextField,
  path: componentsPath,
  designLink: _design,
)
Widget searchField(BuildContext context) => CatalogFrame(
  child: AppTextField(
    kind: AppTextFieldKind.search,
    hint: context.knobs.string(label: 'Dica', initialValue: 'Buscar jogos'),
    enabled: context.knobs.boolean(label: 'Habilitado', initialValue: true),
  ),
);

@UseCase(
  name: 'Estados',
  type: AppTextField,
  path: componentsPath,
  designLink: _design,
)
Widget textFieldStates(BuildContext context) => CatalogFrame(
  child: CatalogColumn(
    children: [
      for (final kind in AppTextFieldKind.values)
        CatalogRow(
          children: [
            for (final state in AppTextFieldState.values)
              AppTextFieldView(
                kind: kind,
                state: state,
                label: kind == AppTextFieldKind.text ? 'Nome de usuário' : null,
                helper: state == AppTextFieldState.error
                    ? 'Esse nome já está em uso.'
                    : null,
                child: const Text('seu_nome'),
              ),
          ],
        ),
    ],
  ),
);
