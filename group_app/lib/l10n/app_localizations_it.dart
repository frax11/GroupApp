// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'GroupApp';

  @override
  String get languageSelection => 'Seleziona una lingua:';

  @override
  String get englishOption => 'Inglese';

  @override
  String get italianOption => 'Italiano';

  @override
  String get submit => 'Invia';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get pswSuggestion =>
      '8 caratteri\n1 lettera maiuscola\n1 carattere speciale (!@#\$&.*)\n1 numero (0-9)';

  @override
  String get logInError => 'Testo non valido';

  @override
  String get loginError => 'Credenziali errate!';

  @override
  String get nickname => 'Nickname';

  @override
  String get haveAccount => 'Clicca qui se hai già un account';

  @override
  String get notHaveAccount => 'Clicca qui se non hai un account';

  @override
  String get login => 'Accedi';

  @override
  String get registration => 'Registrazione';

  @override
  String get home => 'Home';

  @override
  String get create => 'Crea';

  @override
  String get profile => 'Profilo';

  @override
  String get sport => 'Sport';

  @override
  String get study => 'Studio';

  @override
  String get hangout => 'Uscite';

  @override
  String get createEventTitle => 'Crea evento';

  @override
  String get notAuthenticated => 'Devi essere autenticato';

  @override
  String get eventTitleLabel => 'Titolo';

  @override
  String get eventTitlePreview => 'Titolo evento';

  @override
  String get eventDescriptionLabel => 'Descrizione';

  @override
  String get eventDescriptionPreview => 'Descrizione breve';

  @override
  String get maxParticipantsLabel => 'Max partecipanti';

  @override
  String get requiredFieldError => 'Campo obbligatorio';

  @override
  String get invalidNumberError => 'Inserisci un numero valido';

  @override
  String get dateTimeLabel => 'Data e ora';

  @override
  String get publishButton => 'Pubblica';

  @override
  String get pickOnMap => 'Scegli su mappa';

  @override
  String get useCurrentLocation => 'Usa posizione attuale';

  @override
  String get selectedLocationLabel => 'Luogo selezionato';

  @override
  String get locationRequiredError =>
      'Scegli un luogo sulla mappa o attiva il GPS';
}
