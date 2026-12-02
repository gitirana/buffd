import 'package:buffd_flutter/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

export 'app_localizations.dart';

const appLocale = Locale('pt', 'BR');

const List<Locale> appSupportedLocales = [appLocale];

const List<LocalizationsDelegate<Object?>> appLocalizationsDelegates = [
  AppLocalizations.delegate,
  ...GlobalMaterialLocalizations.delegates,
];
