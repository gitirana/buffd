import 'package:buffd_flutter/core/errors/error_monitoring.dart';
import 'package:buffd_flutter/core/errors/monitoring_settings.dart';
import 'package:buffd_flutter/core/storage/shared_preferences_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> bootstrap(Widget Function() builder) async {
  WidgetsFlutterBinding.ensureInitialized();
  final preferences = await SharedPreferences.getInstance();
  await runWithErrorMonitoring(
    const MonitoringSettings.fromDefines(),
    () => runApp(
      ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
        child: builder(),
      ),
    ),
  );
}
