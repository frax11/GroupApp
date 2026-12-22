import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_it.dart';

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
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('it'),
  ];

  /// Suggerimento sui requisiti della password
  ///
  /// In it, this message translates to:
  /// **'8 caratteri\n1 lettera Maiuscola\n1 carattere speciale (!@#\$&.*)\n1 numero (0-9)'**
  String get pswSuggestion;

  /// Titolo dell'applicazione
  ///
  /// In it, this message translates to:
  /// **'GroupApp'**
  String get appTitle;

  /// Titolo della selezione della lingua
  ///
  /// In it, this message translates to:
  /// **'Seleziona una lingua:'**
  String get languageSelection;

  /// Opzione per la lingua inglese
  ///
  /// In it, this message translates to:
  /// **'Inglese'**
  String get englishOption;

  /// Opzione per la lingua italiana
  ///
  /// In it, this message translates to:
  /// **'Italiano'**
  String get italianOption;

  /// Etichetta del pulsante di invio
  ///
  /// In it, this message translates to:
  /// **'invia'**
  String get submit;

  /// Etichetta del campo email
  ///
  /// In it, this message translates to:
  /// **'email'**
  String get email;

  /// Etichetta del campo password
  ///
  /// In it, this message translates to:
  /// **'password'**
  String get password;

  /// Messaggio mostrato in caso di dati di accesso non validi
  ///
  /// In it, this message translates to:
  /// **'Testo non valido'**
  String get logInError;

  /// Etichetta del campo nickname
  ///
  /// In it, this message translates to:
  /// **'nickname'**
  String get nickname;

  /// Link per gli utenti che hanno già un account
  ///
  /// In it, this message translates to:
  /// **'clicca qua se hai già un account'**
  String get haveAccount;

  /// Link per gli utenti che non hanno ancora un account
  ///
  /// In it, this message translates to:
  /// **'clicca qua se non hai già un account'**
  String get notHaveAccount;

  /// gruppo per sport
  ///
  /// In it, this message translates to:
  /// **'sport'**
  String get sport;

  /// gruppo per studiare
  ///
  /// In it, this message translates to:
  /// **'studiare'**
  String get study;

  /// gruppo per uscite
  ///
  /// In it, this message translates to:
  /// **'uscite'**
  String get hangout;

  /// Errore generico di Login
  ///
  /// In it, this message translates to:
  /// **'Credenziali Errate!'**
  String get loginError;

  /// Profile button Name
  ///
  /// In it, this message translates to:
  /// **'Profilo'**
  String get profile;

  /// HomePage button Name
  ///
  /// In it, this message translates to:
  /// **'Home'**
  String get home;

  /// Create button name
  ///
  /// In it, this message translates to:
  /// **'Crea'**
  String get create;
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
      <String>['en', 'it'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'it':
      return AppLocalizationsIt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
