import 'package:buffd_flutter/core/design_system/components/app_button.dart';
import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/core/design_system/patterns/app_checkbox.dart';
import 'package:buffd_flutter/core/design_system/patterns/app_switch.dart';
import 'package:buffd_flutter/core/design_system/patterns/app_tabs.dart';
import 'package:buffd_flutter/core/design_system/patterns/callout.dart';
import 'package:buffd_flutter/core/design_system/patterns/favorite_slot.dart';
import 'package:buffd_flutter/core/design_system/patterns/file_drop_zone.dart';
import 'package:buffd_flutter/core/design_system/patterns/list_row.dart';
import 'package:buffd_flutter/core/design_system/patterns/page_indicator.dart';
import 'package:buffd_flutter/core/design_system/patterns/select_field.dart';
import 'package:buffd_flutter/core/design_system/patterns/social_button.dart';
import 'package:buffd_flutter/core/design_system/patterns/stat_item.dart';
import 'package:buffd_flutter/core/design_system/patterns/user_row.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_spacing.g.dart';
import 'package:buffd_widgetbook/catalog.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart';

Widget _mobile(Widget child) => CatalogFrame(
  child: SizedBox(width: mobileWidth, child: child),
);

const Map<AuthProvider, String> _providerNames = {
  AuthProvider.google: 'Google',
  AuthProvider.apple: 'Apple',
  AuthProvider.discord: 'Discord',
  AuthProvider.steam: 'Steam',
};

@UseCase(
  name: 'Aceite',
  type: AppCheckbox,
  path: patternsPath,
  designLink: '${figmaNode}2111-112',
)
Widget checkbox(BuildContext context) {
  final showError = context.knobs.boolean(label: 'Erro');
  var accepted = false;
  return _mobile(
    StatefulBuilder(
      builder: (context, setState) => AppCheckbox(
        label: 'Li e aceito os termos de uso e a política de privacidade',
        value: accepted,
        error: showError && !accepted ? 'Aceite para criar a conta' : null,
        onChanged: (value) => setState(() => accepted = value),
      ),
    ),
  );
}

@UseCase(
  name: 'Provedores',
  type: SocialButton,
  path: patternsPath,
  designLink: '${figmaNode}2111-132',
)
Widget socialButtons(BuildContext context) => _mobile(
  Column(
    mainAxisSize: MainAxisSize.min,
    spacing: AppSpacing.spacingSm,
    children: [
      for (final MapEntry(key: provider, value: name) in _providerNames.entries)
        SocialButton(
          provider: provider,
          label: 'Continuar com $name',
          onPressed: () {},
        ),
    ],
  ),
);

@UseCase(
  name: 'Passos',
  type: PageIndicator,
  path: patternsPath,
  designLink: '${figmaNode}2111-148',
)
Widget pageIndicator(BuildContext context) {
  final step = context.knobs.int.slider(
    label: 'Passo',
    initialValue: 1,
    min: 1,
    max: 3,
  );
  return CatalogFrame(
    child: PageIndicator(
      count: 3,
      current: step - 1,
      semanticLabel: 'Passo $step de 3',
    ),
  );
}

@UseCase(
  name: 'Ligar e desligar',
  type: AppSwitch,
  path: patternsPath,
  designLink: '${figmaNode}2120-102',
)
Widget appSwitch(BuildContext context) {
  var on = true;
  return CatalogFrame(
    child: StatefulBuilder(
      builder: (context, setState) => AppSwitch(
        value: on,
        semanticLabel: 'Perfil privado',
        onChanged: (value) => setState(() => on = value),
      ),
    ),
  );
}

@UseCase(
  name: 'Configurações',
  type: ListRow,
  path: patternsPath,
  designLink: '${figmaNode}2120-141',
)
Widget listRows(BuildContext context) {
  var private = false;
  return _mobile(
    StatefulBuilder(
      builder: (context, setState) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListRow(
            label: 'Aparência',
            description: 'Gamer',
            icon: AppIcons.palette,
            trailing: const ListRowChevron(),
            onTap: () {},
          ),
          ListRow(
            label: 'Perfil privado',
            description: 'Só seu nome e avatar ficam visíveis',
            icon: AppIcons.lock,
            trailing: AppSwitch(
              value: private,
              onChanged: (value) => setState(() => private = value),
            ),
          ),
          ListRow(label: 'Sair', icon: AppIcons.logout, onTap: () {}),
          ListRow(
            label: 'Excluir conta',
            icon: AppIcons.trash,
            tone: ListRowTone.danger,
            onTap: () {},
          ),
        ],
      ),
    ),
  );
}

@UseCase(
  name: 'Seguidores e seguindo',
  type: AppTabs,
  path: patternsPath,
  designLink: '${figmaNode}2120-152',
)
Widget tabs(BuildContext context) {
  var index = 0;
  return _mobile(
    StatefulBuilder(
      builder: (context, setState) => AppTabs(
        labels: const ['Seguidores · 128', 'Seguindo · 96'],
        selectedIndex: index,
        onChanged: (value) => setState(() => index = value),
      ),
    ),
  );
}

@UseCase(
  name: 'Estatísticas do perfil',
  type: StatItem,
  path: patternsPath,
  designLink: '${figmaNode}2120-163',
)
Widget statItems(BuildContext context) => const CatalogFrame(
  child: CatalogRow(
    children: [
      StatItem(value: '42', label: 'Zerados'),
      StatItem(value: '318 h', label: 'Jogadas'),
      StatItem(value: '4,1', label: 'Nota média'),
    ],
  ),
);

@UseCase(
  name: 'Pessoa',
  type: UserRow,
  path: patternsPath,
  designLink: '${figmaNode}2121-115',
)
Widget userRow(BuildContext context) {
  final showAction = context.knobs.boolean(
    label: 'Mostrar ação',
    initialValue: true,
  );
  var following = false;
  return _mobile(
    StatefulBuilder(
      builder: (context, setState) => UserRow(
        initials: 'RZ',
        username: 'rafa.zera',
        meta: '312 seguidores',
        onTap: () {},
        action: showAction
            ? AppButton(
                label: following ? 'Seguindo' : 'Seguir',
                variant: following
                    ? AppButtonVariant.ghost
                    : AppButtonVariant.secondary,
                size: AppButtonSize.small,
                onPressed: () => setState(() => following = !following),
              )
            : null,
      ),
    ),
  );
}

@UseCase(
  name: 'Vazio e preenchido',
  type: FavoriteSlot,
  path: patternsPath,
  designLink: '${figmaNode}2121-143',
)
Widget favoriteSlots(BuildContext context) => CatalogFrame(
  child: CatalogRow(
    children: [
      for (var index = 0; index < 5; index++)
        FavoriteSlot(
          semanticLabel: index < 3 ? 'Favorito ${index + 1}' : 'Escolher',
          filled: index < 3,
          onTap: () {},
        ),
    ],
  ),
);

@UseCase(
  name: 'Tons',
  type: Callout,
  path: patternsPath,
  designLink: '${figmaNode}2121-159',
)
Widget callouts(BuildContext context) => _mobile(
  const Column(
    mainAxisSize: MainAxisSize.min,
    spacing: AppSpacing.spacingLg,
    children: [
      Callout(message: 'Mantenha pelo menos uma forma de entrar ligada.'),
      Callout(
        message:
            'A exclusão é definitiva. Seus dados são apagados em até '
            '24 horas.',
        tone: CalloutTone.danger,
      ),
    ],
  ),
);

@UseCase(
  name: 'Importar CSV',
  type: FileDropZone,
  path: patternsPath,
  designLink: '${figmaNode}2121-191',
)
Widget fileDropZone(BuildContext context) {
  var picked = false;
  return _mobile(
    StatefulBuilder(
      builder: (context, setState) => FileDropZone(
        title: picked ? 'biblioteca.csv' : 'Escolha um arquivo CSV',
        description: picked
            ? '248 linhas · 36 KB'
            : 'Uma linha por jogo, com cabeçalho',
        actionLabel: picked ? 'Trocar arquivo' : 'Escolher arquivo',
        selected: picked,
        onPick: () => setState(() => picked = !picked),
      ),
    ),
  );
}

@UseCase(
  name: 'Mapear coluna',
  type: SelectField,
  path: patternsPath,
  designLink: '${figmaNode}2121-207',
)
Widget selectField(BuildContext context) {
  final open = context.knobs.boolean(label: 'Aberto');
  return CatalogFrame(
    child: SelectField(
      label: 'Coluna "Status"',
      value: context.knobs.string(label: 'Valor', initialValue: 'Status'),
      open: open,
      onTap: () {},
    ),
  );
}
