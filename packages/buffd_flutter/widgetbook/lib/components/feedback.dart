import 'package:buffd_flutter/core/design_system/components/app_button.dart';
import 'package:buffd_flutter/core/design_system/components/app_sheet.dart';
import 'package:buffd_flutter/core/design_system/components/app_toast.dart';
import 'package:buffd_flutter/core/design_system/components/status_chip.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_widgetbook/catalog.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart';

const _toastDesign = '${figmaNode}2006-188';
const _sheetDesign = '${figmaNode}2006-193';

const Map<AppToastType, String> _toastMessages = {
  AppToastType.xp: 'Jogo zerado',
  AppToastType.success: 'Registro salvo',
  AppToastType.error: 'Não foi possível salvar',
  AppToastType.info: 'Você tem 3 notificações',
};

@UseCase(
  name: 'Tipos',
  type: AppToast,
  path: componentsPath,
  designLink: _toastDesign,
)
Widget toasts(BuildContext context) {
  final withAction = context.knobs.boolean(label: 'Ação');
  return CatalogFrame(
    child: SizedBox(
      width: mobileWidth,
      child: CatalogColumn(
        children: [
          for (final MapEntry(key: type, value: message)
              in _toastMessages.entries)
            AppToast(
              type: type,
              message: message,
              amount: type == AppToastType.xp ? '+50 XP' : null,
              actionLabel: withAction ? 'Desfazer' : null,
              onAction: withAction ? () {} : null,
            ),
        ],
      ),
    ),
  );
}

@UseCase(
  name: 'Exibir',
  type: AppToast,
  path: componentsPath,
  designLink: _toastDesign,
)
Widget showToast(BuildContext context) {
  final type = context.knobs.object.dropdown(
    label: 'Tipo',
    options: AppToastType.values,
    labelBuilder: (type) => type.name,
  );
  return CatalogFrame(
    child: Builder(
      builder: (context) => AppButton(
        label: 'Mostrar toast',
        onPressed: () => AppToast.show(
          context,
          type: type,
          message: _toastMessages[type]!,
          amount: type == AppToastType.xp ? '+50 XP' : null,
        ),
      ),
    ),
  );
}

Widget _sheetContent() => const Wrap(
  spacing: AppSpacing.spacingXs,
  children: [
    StatusChip(status: GameStatus.playing, label: 'Jogando'),
    StatusChip(status: GameStatus.beaten, label: 'Zerado'),
  ],
);

@UseCase(
  name: 'Conteúdo',
  type: AppSheet,
  path: componentsPath,
  designLink: _sheetDesign,
)
Widget sheet(BuildContext context) => Align(
  alignment: Alignment.bottomCenter,
  child: SizedBox(
    width: mobileWidth,
    child: AppSheet(
      title: context.knobs.string(label: 'Título', initialValue: 'Registrar'),
      closeLabel: 'Fechar',
      onClose: () {},
      child: _sheetContent(),
    ),
  ),
);

@UseCase(
  name: 'Exibir',
  type: AppSheet,
  path: componentsPath,
  designLink: _sheetDesign,
)
Widget showSheet(BuildContext context) => CatalogFrame(
  child: Builder(
    builder: (context) => AppButton(
      label: 'Abrir sheet',
      onPressed: () => AppSheet.show<void>(
        context,
        title: 'Registrar',
        closeLabel: 'Fechar',
        child: _sheetContent(),
      ),
    ),
  ),
);
