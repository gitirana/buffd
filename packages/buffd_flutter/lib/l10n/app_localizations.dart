import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('pt')];

  /// Nome do app no título da janela e no seletor de apps
  ///
  /// In pt, this message translates to:
  /// **'Buffd'**
  String get appTitle;

  /// Rótulo de acessibilidade do botão do TopBar que alterna entre os temas Gamer e Cozy
  ///
  /// In pt, this message translates to:
  /// **'Trocar tema'**
  String get themeToggleLabel;

  /// Título do TopBar da tela de status do servidor
  ///
  /// In pt, this message translates to:
  /// **'Status do servidor'**
  String get healthTitle;

  /// Legenda enquanto o app verifica se o servidor responde
  ///
  /// In pt, this message translates to:
  /// **'Verificando o servidor…'**
  String get healthChecking;

  /// Título quando o servidor responde e a versão da API é compatível
  ///
  /// In pt, this message translates to:
  /// **'Servidor disponível'**
  String get healthAvailableTitle;

  /// Descrição com a versão do servidor quando ele está disponível
  ///
  /// In pt, this message translates to:
  /// **'Versão {version} do servidor.'**
  String healthAvailableDescription(String version);

  /// Título quando o servidor não responde ou o banco falha
  ///
  /// In pt, this message translates to:
  /// **'Servidor indisponível'**
  String get healthUnavailableTitle;

  /// Descrição quando o servidor está indisponível
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível conectar. Tente de novo em instantes.'**
  String get healthUnavailableDescription;

  /// Botão que refaz a verificação do servidor
  ///
  /// In pt, this message translates to:
  /// **'Tentar de novo'**
  String get healthRetry;

  /// Título quando a versão da API do servidor é diferente da do app
  ///
  /// In pt, this message translates to:
  /// **'Versão incompatível'**
  String get healthIncompatibleTitle;

  /// Descrição quando app e servidor estão em versões diferentes
  ///
  /// In pt, this message translates to:
  /// **'O app e o servidor estão em versões diferentes. Atualize o app.'**
  String get healthIncompatibleDescription;

  /// Botão que recarrega o app na web ou refaz a verificação no celular
  ///
  /// In pt, this message translates to:
  /// **'Recarregar'**
  String get healthReload;

  /// Título do TopBar da tela Início
  ///
  /// In pt, this message translates to:
  /// **'Início'**
  String get homeTitle;

  /// Título do estado vazio do Início quando ainda não há jogos nem feed
  ///
  /// In pt, this message translates to:
  /// **'Registre seu primeiro jogo'**
  String get homeEmptyTitle;

  /// Descrição do estado vazio do Início
  ///
  /// In pt, this message translates to:
  /// **'Busque um jogo que você está jogando e registre a primeira sessão. Leva três toques.'**
  String get homeEmptyDescription;

  /// Botão do estado vazio do Início que leva à busca de jogos
  ///
  /// In pt, this message translates to:
  /// **'Buscar jogo'**
  String get homeEmptyAction;

  /// Rótulo do destino Início na navegação principal
  ///
  /// In pt, this message translates to:
  /// **'Início'**
  String get navHome;

  /// Rótulo do destino Buscar na navegação principal
  ///
  /// In pt, this message translates to:
  /// **'Buscar'**
  String get navSearch;

  /// Rótulo do destino Biblioteca na navegação principal
  ///
  /// In pt, this message translates to:
  /// **'Biblioteca'**
  String get navLibrary;

  /// Rótulo do destino Progresso na navegação principal
  ///
  /// In pt, this message translates to:
  /// **'Progresso'**
  String get navProgress;

  /// Rótulo do destino Perfil na navegação principal
  ///
  /// In pt, this message translates to:
  /// **'Perfil'**
  String get navProfile;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
