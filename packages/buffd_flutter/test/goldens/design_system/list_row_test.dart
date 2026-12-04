import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/icons/app_icons.dart';
import 'package:buffd_flutter/core/design_system/patterns/app_switch.dart';
import 'package:buffd_flutter/core/design_system/patterns/list_row.dart';
import 'package:material_ui/material_ui.dart';

import '../themed_golden.dart';

Widget _sized(Widget child) => SizedBox(width: 345, child: child);

void main() {
  themedGoldenTest(
    'ListRow',
    fileName: 'list_row',
    builder: () => GoldenTestGroup(
      columns: 2,
      children: [
        GoldenTestScenario(
          name: 'chevron',
          child: _sized(
            ListRow(
              label: 'Aparência',
              description: 'Gamer',
              icon: AppIcons.palette,
              trailing: const ListRowChevron(),
              onTap: () {},
            ),
          ),
        ),
        GoldenTestScenario(
          name: 'switch',
          child: _sized(
            ListRow(
              label: 'Perfil privado',
              description: 'Outras pessoas veem só seu nome de usuário',
              trailing: AppSwitch(value: true, onChanged: (_) {}),
            ),
          ),
        ),
        GoldenTestScenario(
          name: 'plain',
          child: _sized(
            ListRow(label: 'Sair', icon: AppIcons.logout, onTap: () {}),
          ),
        ),
        GoldenTestScenario(
          name: 'danger',
          child: _sized(
            ListRow(
              label: 'Excluir conta',
              icon: AppIcons.trash,
              tone: ListRowTone.danger,
              onTap: () {},
            ),
          ),
        ),
      ],
    ),
  );
}
