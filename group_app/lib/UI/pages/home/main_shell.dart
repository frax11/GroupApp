import 'package:flutter/material.dart';
import 'package:group_app/UI/pages/home/home_page.dart';
import 'package:group_app/UI/pages/home/profile_page.dart';
import 'package:group_app/UI/widgets/appbar_widget.dart';
import 'package:group_app/UI/widgets/drawer_widget.dart';
import 'package:group_app/UI/widgets/navbar_widget.dart';
import 'package:group_app/l10n/app_localizations.dart';
import 'package:group_app/model/support/util/notifiers.dart';

class MainShell extends StatelessWidget {
  const MainShell({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ValueListenableBuilder<int>(
      valueListenable: selectedIndexNotifier,
      builder: (context, selectedIndex, _) {
        final safeIndex = selectedIndex == 1 ? 0 : selectedIndex;
        final title = safeIndex == 2 ? l10n.profile : l10n.home;
        final Widget currentPage =
        safeIndex == 2 ? const ProfilePage() : const HomePage();

        return Scaffold(
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(kToolbarHeight),
            child: AppbarWidget(title: title),
          ),
          drawer: const DrawerWidget(),
          bottomNavigationBar: const NavbarWidget(),
          body: currentPage,
        );
      },
    );
  }
}
