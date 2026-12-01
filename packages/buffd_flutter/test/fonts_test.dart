import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('bundles the four theme font families', () async {
    final manifest = await rootBundle.loadString('FontManifest.json');
    final families = [
      for (final family in jsonDecode(manifest) as List<dynamic>)
        (family as Map<String, dynamic>)['family'],
    ];

    expect(
      families,
      containsAll(<String>['Chakra Petch', 'Inter', 'Fredoka', 'Nunito']),
    );
  });
}
