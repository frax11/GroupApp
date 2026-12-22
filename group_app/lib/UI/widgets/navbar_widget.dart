import 'package:flutter/material.dart';
import 'package:group_app/l10n/app_localizations.dart';
import 'package:group_app/model/support/util/notifiers.dart';

class NavbarWidget extends StatelessWidget {
  const NavbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    AppLocalizations local = AppLocalizations.of(context);
    return ValueListenableBuilder(
      valueListenable: selectedIndexNotifier,
      builder: (context, selectedIndex, child) {
        return NavigationBar(
          destinations: [
            NavigationDestination(icon: Icon(Icons.home), label: local.home),
            NavigationDestination(
              icon: Icon(Icons.person),
              label: local.profile,
            ),
            NavigationDestination(
              icon: Icon(Icons.create),
              label: local.create,
            ),
          ],
          onDestinationSelected: (int index) {
            selectedIndexNotifier.value = index;
          },
          selectedIndex: selectedIndex,
        );
      },
    );
  }
}
