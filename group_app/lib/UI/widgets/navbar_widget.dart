import 'package:flutter/material.dart';
import 'package:group_app/UI/pages/home/create_event_page.dart';
import 'package:group_app/l10n/app_localizations.dart';
import 'package:group_app/model/support/util/notifiers.dart';

class NavbarWidget extends StatelessWidget {
  const NavbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ValueListenableBuilder<int>(
      valueListenable: selectedIndexNotifier,
      builder: (context, selectedIndex, _) {
        return NavigationBar(
          selectedIndex: selectedIndex,
          onDestinationSelected: (index) async {
            if (index == 1) {
              final previousIndex = selectedIndexNotifier.value;
              await Navigator.of(context).push<bool>(
                MaterialPageRoute(builder: (_) => const CreateEventPage()),
              );
              if (!context.mounted) return;
              selectedIndexNotifier.value =
              previousIndex == 1 ? 0 : previousIndex;
              return;
            }
            selectedIndexNotifier.value = index;
          },
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.explore_outlined),
              selectedIcon: const Icon(Icons.explore_rounded),
              label: l10n.home,
            ),
            NavigationDestination(
              icon: const Icon(Icons.add_circle_outline),
              selectedIcon: const Icon(Icons.add_circle),
              label: l10n.create,
            ),
            NavigationDestination(
              icon: const Icon(Icons.account_circle_outlined),
              selectedIcon: const Icon(Icons.account_circle_rounded),
              label: l10n.profile,
            ),
          ],
        );
      },
    );
  }
}