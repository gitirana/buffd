import 'package:buffd_flutter/app/router.dart';
import 'package:buffd_flutter/core/design_system/theme/app_theme.dart';
import 'package:buffd_flutter/core/design_system/theme/theme_preference.dart';
import 'package:buffd_flutter/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class BuffdApp extends ConsumerWidget {
  const BuffdApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preference = ref.watch(themePreferenceControllerProvider);
    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(preference.resolve(Brightness.light)),
      darkTheme: buildAppTheme(preference.resolve(Brightness.dark)),
      locale: appLocale,
      supportedLocales: appSupportedLocales,
      localizationsDelegates: appLocalizationsDelegates,
      routerConfig: ref.watch(routerProvider),
    );
  }
}
