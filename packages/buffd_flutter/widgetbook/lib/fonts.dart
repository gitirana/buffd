import 'dart:convert';

import 'package:flutter/services.dart';

const String _packagePrefix = 'packages/buffd_flutter/';

Future<void> loadAppFonts() async {
  final manifest = jsonDecode(
    await rootBundle.loadString('FontManifest.json'),
  ) as List<dynamic>;
  for (final entry in manifest.cast<Map<String, dynamic>>()) {
    final family = entry['family'] as String;
    if (!family.startsWith(_packagePrefix)) continue;
    final loader = FontLoader(family.substring(_packagePrefix.length));
    for (final font in (entry['fonts'] as List<dynamic>)) {
      final asset = (font as Map<String, dynamic>)['asset'] as String;
      loader.addFont(rootBundle.load(asset));
    }
    await loader.load();
  }
}
