import 'package:flutter/material.dart';
import 'package:group_app/UI/pages/event/create_event_page.dart';
import 'package:group_app/l10n/app_localizations.dart';
import 'package:group_app/model/support/util/notifiers.dart';

class NavbarWidget extends StatelessWidget {
  const NavbarWidget({super.key});

  static const int createIndex = 2;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ValueListenableBuilder<int>(
      valueListenable: selectedIndexNotifier,
      builder: (context, selectedIndex, _) {
        final safeIndex = selectedIndex.clamp(0, 3);

        return NavigationBar(
          selectedIndex: safeIndex,
          onDestinationSelected: (index) async {
            if (index == createIndex) {
              final previousIndex = safeIndex;
              await Navigator.of(context).push<bool>(
                MaterialPageRoute(builder: (_) => const CreateEventPage()),
              );
              if (!context.mounted) return;
              selectedIndexNotifier.value = previousIndex;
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
              icon: const Icon(Icons.dashboard_outlined),
              selectedIcon: const Icon(Icons.dashboard_rounded),
              label: 'Dashboard',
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