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
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('it'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In it, this message translates to:
  /// **'GroupApp'**
  String get appTitle;

  /// No description provided for @languageSelection.
  ///
  /// In it, this message translates to:
  /// **'Seleziona una lingua:'**
  String get languageSelection;

  /// No description provided for @englishOption.
  ///
  /// In it, this message translates to:
  /// **'Inglese'**
  String get englishOption;

  /// No description provided for @italianOption.
  ///
  /// In it, this message translates to:
  /// **'Italiano'**
  String get italianOption;

  /// No description provided for @submit.
  ///
  /// In it, this message translates to:
  /// **'Invia'**
  String get submit;

  /// No description provided for @email.
  ///
  /// In it, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In it, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @pswSuggestion.
  ///
  /// In it, this message translates to:
  /// **'8 caratteri\n1 lettera maiuscola\n1 carattere speciale (!@#\$&.*)\n1 numero (0-9)'**
  String get pswSuggestion;

  /// No description provided for @logInError.
  ///
  /// In it, this message translates to:
  /// **'Testo non valido'**
  String get logInError;

  /// No description provided for @loginError.
  ///
  /// In it, this message translates to:
  /// **'Credenziali errate!'**
  String get loginError;

  /// No description provided for @nickname.
  ///
  /// In it, this message translates to:
  /// **'Nickname'**
  String get nickname;

  /// No description provided for @haveAccount.
  ///
  /// In it, this message translates to:
  /// **'Clicca qui se hai già un account'**
  String get haveAccount;

  /// No description provided for @notHaveAccount.
  ///
  /// In it, this message translates to:
  /// **'Clicca qui se non hai un account'**
  String get notHaveAccount;

  /// No description provided for @login.
  ///
  /// In it, this message translates to:
  /// **'Accedi'**
  String get login;

  /// No description provided for @registration.
  ///
  /// In it, this message translates to:
  /// **'Registrazione'**
  String get registration;

  /// No description provided for @home.
  ///
  /// In it, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @create.
  ///
  /// In it, this message translates to:
  /// **'Crea'**
  String get create;

  /// No description provided for @profile.
  ///
  /// In it, this message translates to:
  /// **'Profilo'**
  String get profile;

  /// No description provided for @sport.
  ///
  /// In it, this message translates to:
  /// **'Sport'**
  String get sport;

  /// No description provided for @study.
  ///
  /// In it, this message translates to:
  /// **'Studio'**
  String get study;

  /// No description provided for @hangout.
  ///
  /// In it, this message translates to:
  /// **'Uscite'**
  String get hangout;

  /// No description provided for @createEventTitle.
  ///
  /// In it, this message translates to:
  /// **'Crea evento'**
  String get createEventTitle;

  /// No description provided for @notAuthenticated.
  ///
  /// In it, this message translates to:
  /// **'Devi essere autenticato'**
  String get notAuthenticated;

  /// No description provided for @eventTitleLabel.
  ///
  /// In it, this message translates to:
  /// **'Titolo'**
  String get eventTitleLabel;

  /// No description provided for @eventTitlePreview.
  ///
  /// In it, this message translates to:
  /// **'Titolo evento'**
  String get eventTitlePreview;

  /// No description provided for @eventDescriptionLabel.
  ///
  /// In it, this message translates to:
  /// **'Descrizione'**
  String get eventDescriptionLabel;

  /// No description provided for @eventDescriptionPreview.
  ///
  /// In it, this message translates to:
  /// **'Descrizione breve'**
  String get eventDescriptionPreview;

  /// No description provided for @maxParticipantsLabel.
  ///
  /// In it, this message translates to:
  /// **'Max partecipanti'**
  String get maxParticipantsLabel;

  /// No description provided for @requiredFieldError.
  ///
  /// In it, this message translates to:
  /// **'Campo obbligatorio'**
  String get requiredFieldError;

  /// No description provided for @invalidNumberError.
  ///
  /// In it, this message translates to:
  /// **'Inserisci un numero valido'**
  String get invalidNumberError;

  /// No description provided for @dateTimeLabel.
  ///
  /// In it, this message translates to:
  /// **'Data e ora'**
  String get dateTimeLabel;

  /// No description provided for @publishButton.
  ///
  /// In it, this message translates to:
  /// **'Pubblica'**
  String get publishButton;

  /// No description provided for @pickOnMap.
  ///
  /// In it, this message translates to:
  /// **'Scegli su mappa'**
  String get pickOnMap;

  /// No description provided for @useCurrentLocation.
  ///
  /// In it, this message translates to:
  /// **'Usa posizione attuale'**
  String get useCurrentLocation;

  /// No description provided for @selectedLocationLabel.
  ///
  /// In it, this message translates to:
  /// **'Luogo selezionato'**
  String get selectedLocationLabel;

  /// No description provided for @locationRequiredError.
  ///
  /// In it, this message translates to:
  /// **'Scegli un luogo sulla mappa o attiva il GPS'**
  String get locationRequiredError;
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
