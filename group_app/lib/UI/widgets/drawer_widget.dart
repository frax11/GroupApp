import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:group_app/model/support/util/notifiers.dart';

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
                child: CountryFlag.fromCountryCode("IT"),
                onTap: () {
                  _changeLocale(context, Locale('it', 'IT'));
                  Navigator.of(context).pop();
                },
              ),
              PopupMenuItem(
                child: CountryFlag.fromCountryCode("GB"),
                onTap: () {
                  _changeLocale(context, Locale('en', 'UK'));
                  Navigator.of(context).pop();
                },
              ),
            ],
            icon: Icon(Icons.language_rounded),
          ),
        ],
      ),
    );
  }

  void _changeLocale(BuildContext context, Locale newLocale) {
    localeNotifier.value = newLocale;
  }
}
