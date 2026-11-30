import 'package:flutter/material.dart';
import 'package:group_app/l10n/app_localizations.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(localizations?.appTitle ?? '')),
      body: Container(
        alignment: Alignment.center,
        child: Column(
          children: [
            Text(localizations?.languageSelection ?? ''),
            ElevatedButton(
              onPressed: () {
                return _changeLocale(context, Locale('en'));
              },
              child: Text(localizations?.englishOption ?? ''),
            ),
            ElevatedButton(
              onPressed: () {
                return _changeLocale(context, Locale('it'));
              },
              child: Text(localizations?.italianOption ?? ''),
            ),
          ],
        ),
      ),
    );
  }

  void _changeLocale(BuildContext context, Locale newLocale) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (BuildContext context) => Localizations.override(
          context: context,
          locale: newLocale,
          child: HomePage(),
        ),
      ),
    );
  }
}
