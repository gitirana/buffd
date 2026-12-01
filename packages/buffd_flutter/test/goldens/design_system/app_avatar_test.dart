import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/components/app_avatar.dart';

import '../themed_golden.dart';

void main() {
  themedGoldenTest(
    'Avatar',
    fileName: 'app_avatar',
    builder: () => GoldenTestGroup(
      columns: 6,
      children: [
        for (final size in AppAvatarSize.values)
          for (final frame in AppAvatarFrame.values)
            GoldenTestScenario(
              name: '${size.name} ${frame.name}',
              child: AppAvatar(initials: 'LM', size: size, frame: frame),
            ),
      ],
    ),
  );
}
