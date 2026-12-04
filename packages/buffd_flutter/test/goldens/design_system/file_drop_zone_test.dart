import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/patterns/file_drop_zone.dart';
import 'package:material_ui/material_ui.dart';

import '../themed_golden.dart';

void main() {
  themedGoldenTest(
    'FileDropZone',
    fileName: 'file_drop_zone',
    builder: () => GoldenTestGroup(
      columns: 2,
      children: [
        GoldenTestScenario(
          name: 'empty',
          child: SizedBox(
            width: 345,
            child: FileDropZone(
              title: 'Escolha um arquivo CSV',
              description: 'Uma linha por jogo, com cabeçalho',
              actionLabel: 'Escolher arquivo',
              onPick: () {},
            ),
          ),
        ),
        GoldenTestScenario(
          name: 'selected',
          child: SizedBox(
            width: 345,
            child: FileDropZone(
              title: 'biblioteca.csv',
              description: '248 linhas · 36 KB',
              actionLabel: 'Trocar arquivo',
              selected: true,
              onPick: () {},
            ),
          ),
        ),
      ],
    ),
  );
}
