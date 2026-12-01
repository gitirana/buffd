import 'package:buffd_flutter/core/design_system/theme/app_theme.dart';
import 'package:buffd_flutter/core/design_system/tokens/app_tokens.g.dart';
import 'package:buffd_widgetbook/fonts.dart';
import 'package:buffd_widgetbook/main.directories.g.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await loadAppFonts();
  runApp(const CatalogApp());
}

@widgetbook.App()
class CatalogApp extends StatelessWidget {
  const CatalogApp({this.initialRoute = '/', super.key});

  final String initialRoute;

  @override
  Widget build(BuildContext context) => Widgetbook(
    initialRoute: initialRoute,
    directories: directories,
    appBuilder: catalogAppBuilder,
    addons: [
      ThemeAddon<AppTokens>(
        themes: [
          for (final tokens in AppTokens.values)
            WidgetbookTheme(name: tokens.name, data: tokens),
        ],
        themeBuilder: catalogThemeBuilder,
      ),
      TextScaleAddon(min: 1, max: 2, divisions: 4),
    ],
  );
}

Widget catalogAppBuilder(BuildContext context, Widget child) => MaterialApp(
  debugShowCheckedModeBanner: false,
  locale: const Locale('pt', 'BR'),
  supportedLocales: const [Locale('pt', 'BR')],
  localizationsDelegates: GlobalMaterialLocalizations.delegates,
  home: child,
);

Widget catalogThemeBuilder(
  BuildContext context,
  AppTokens tokens,
  Widget child,
) => Theme(
  data: buildAppTheme(tokens),
  child: Scaffold(body: child),
);
