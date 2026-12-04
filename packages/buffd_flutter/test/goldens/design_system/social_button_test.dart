import 'package:alchemist/alchemist.dart';
import 'package:buffd_flutter/core/design_system/patterns/social_button.dart';
import 'package:material_ui/material_ui.dart';

import '../themed_golden.dart';

const Map<AuthProvider, String> _labels = {
  AuthProvider.google: 'Continuar com Google',
  AuthProvider.apple: 'Continuar com Apple',
  AuthProvider.discord: 'Continuar com Discord',
  AuthProvider.steam: 'Continuar com Steam',
};

void main() {
  themedGoldenTest(
    'SocialButton',
    fileName: 'social_button',
    builder: () => GoldenTestGroup(
      columns: 2,
      children: [
        for (final MapEntry(key: provider, value: label) in _labels.entries)
          GoldenTestScenario(
            name: provider.name,
            child: SizedBox(
              width: 345,
              child: SocialButton(
                provider: provider,
                label: label,
                onPressed: () {},
              ),
            ),
          ),
      ],
    ),
  );
}
