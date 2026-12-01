import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/components/top_bar.dart';
import 'package:flutter/widgets.dart';

import '../themed_golden.dart';

const _mobileWidth = 393.0;

void main() {
  themedGoldenTest(
    'TopBar',
    fileName: 'top_bar',
    builder: () => GoldenTestGroup(
      columns: 1,
      children: [
        GoldenTestScenario(
          name: 'main',
          child: const SizedBox(
            width: _mobileWidth,
            child: AppTopBar.main(title: 'Sua jogatina', avatarInitials: 'LM'),
          ),
        ),
        GoldenTestScenario(
          name: 'main without notifications and avatar',
          child: const SizedBox(
            width: _mobileWidth,
            child: AppTopBar.main(
              title: 'Buffd',
              showNotifications: false,
              showAvatar: false,
            ),
          ),
        ),
        GoldenTestScenario(
          name: 'back',
          child: const SizedBox(
            width: _mobileWidth,
            child: AppTopBar.back(title: 'Sua jogatina'),
          ),
        ),
      ],
    ),
  );
}
