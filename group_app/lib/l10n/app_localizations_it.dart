// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get pswSuggestion => '8 caratteri\n1 lettera Maiusocla\n1 carattere speciale (!@#\$&.*)\n1 numero (0-9)';

  @override
  String get appTitle => 'GroupApp';

  @override
  String get languageSelection => 'Seleziona una lingua:';

  @override
  String get englishOption => 'Inglese';

  @override
  String get italianOption => 'Italiano';

  @override
  String get submit => 'invia';

  @override
  String get email => 'email';

  @override
  String get password => 'password';

  @override
  String get logInError => 'Testo non valido';

  @override
  String get name => 'nome';

  @override
  String get surname => 'cognome';

  @override
  String get haveAccount => 'clicca qua se hai già un account';

  @override
  String get notHaveAccount => 'clicca qua se non hai già un account';
}
