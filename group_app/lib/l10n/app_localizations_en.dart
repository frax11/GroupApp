// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'GroupApp';

  @override
  String get languageSelection => 'Select a language:';

  @override
  String get englishOption => 'English';

  @override
  String get italianOption => 'Italian';

  @override
  String get submit => 'Submit';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get pswSuggestion =>
      '8 characters length\n1 letter in Upper Case\n1 Special Character (!@#\$&.*)\n1 numeral (0-9)';

  @override
  String get logInError => 'Text not valid';

  @override
  String get loginError => 'Wrong credentials!';

  @override
  String get nickname => 'Nickname';

  @override
  String get haveAccount => 'Click here if you already have one';

  @override
  String get notHaveAccount => 'Click here if you don\'t have one';

  @override
  String get login => 'Sign in';

  @override
  String get registration => 'Registration';

  @override
  String get home => 'Home';

  @override
  String get create => 'Create';

  @override
  String get profile => 'Profile';

  @override
  String get sport => 'Sport';

  @override
  String get study => 'Study';

  @override
  String get hangout => 'Hangout';

  @override
  String get createEventTitle => 'Create event';

  @override
  String get notAuthenticated => 'You must be signed in';

  @override
  String get eventTitleLabel => 'Title';

  @override
  String get eventTitlePreview => 'Event title';

  @override
  String get eventDescriptionLabel => 'Description';

  @override
  String get eventDescriptionPreview => 'Short description';

  @override
  String get maxParticipantsLabel => 'Max participants';

  @override
  String get requiredFieldError => 'Required field';

  @override
  String get invalidNumberError => 'Enter a valid number';

  @override
  String get dateTimeLabel => 'Date and time';

  @override
  String get publishButton => 'Publish';

  @override
  String get pickOnMap => 'Pick on map';

  @override
  String get useCurrentLocation => 'Use current location';

  @override
  String get selectedLocationLabel => 'Selected place';

  @override
  String get locationRequiredError => 'Select a place on the map or enable GPS';
}
