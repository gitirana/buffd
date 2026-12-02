// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Buffd';

  @override
  String get themeToggleLabel => 'Trocar tema';

  @override
  String get healthTitle => 'Status do servidor';

  @override
  String get healthChecking => 'Verificando o servidor…';

  @override
  String get healthAvailableTitle => 'Servidor disponível';

  @override
  String healthAvailableDescription(String version) {
    return 'Versão $version do servidor.';
  }

  @override
  String get healthUnavailableTitle => 'Servidor indisponível';

  @override
  String get healthUnavailableDescription =>
      'Não foi possível conectar. Tente de novo em instantes.';

  @override
  String get healthRetry => 'Tentar de novo';

  @override
  String get healthIncompatibleTitle => 'Versão incompatível';

  @override
  String get healthIncompatibleDescription =>
      'O app e o servidor estão em versões diferentes. Atualize o app.';

  @override
  String get healthReload => 'Recarregar';
}
