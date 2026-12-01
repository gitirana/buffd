import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/components/status_chip.dart';

import '../themed_golden.dart';

const Map<GameStatus, String> _labels = {
  GameStatus.wantToPlay: 'Quero jogar',
  GameStatus.playing: 'Jogando',
  GameStatus.beaten: 'Zerado',
  GameStatus.completed: '100%',
  GameStatus.paused: 'Pausado',
  GameStatus.abandoned: 'Abandonado',
};

void main() {
  themedGoldenTest(
    'StatusChip',
    fileName: 'status_chip',
    builder: () => GoldenTestGroup(
      columns: 3,
      children: [
        for (final status in GameStatus.values)
          GoldenTestScenario(
            name: status.name,
            child: StatusChip(status: status, label: _labels[status]!),
          ),
      ],
    ),
  );
}
