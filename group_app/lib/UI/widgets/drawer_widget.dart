import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:group_app/UI/pages/home_page.dart';
import 'package:group_app/l10n/app_localizations.dart';

class DrawerWidget extends StatelessWidget {
  const DrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          PopupMenuButton(
            itemBuilder: (context) => [
              PopupMenuItem(
                child: CountryFlag.fromCountryCode("ITA"),
                onTap: () => (_changeLocale(context, Locale("it"))),
              ),
              PopupMenuItem(
                child: CountryFlag.fromCountryCode("USA"),
                onTap: () => (_changeLocale(context, Locale("en"))),
              ),
            ],
            icon: Icon(Icons.language_rounded),
          ),
        ],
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
