// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get pswSuggestion =>
      '8 characters length\n1 letters in Upper Case\n1 Special Character (!@#\$&.*)\n1 numerals (0-9)';

  @override
  String get appTitle => 'GroupApp';

  @override
  String get languageSelection => 'Select a language:';

  @override
  String get englishOption => 'English';

  @override
  String get italianOption => 'Italian';

  @override
  String get submit => 'submit';

  @override
  String get email => 'email';

  @override
  String get password => 'password';

  @override
  String get logInError => 'Text not valid';

  @override
  String get nickname => 'nickname';

  @override
  String get haveAccount => 'click here if you have already one';

  @override
  String get notHaveAccount => 'click here if you dont have one';

  @override
  String get sport => 'sport';

  @override
  String get study => 'study';

  @override
  String get hangout => 'hangout';

  @override
  String get loginError => 'Wrong Credentials!';

  @override
  String get profile => 'Profile';

  @override
  String get home => 'Home';

  @override
  String get create => 'Create';
}
