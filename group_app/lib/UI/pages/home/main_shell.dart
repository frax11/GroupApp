import 'package:flutter/material.dart';
import 'package:group_app/UI/pages/home/dashboard_page.dart';
import 'package:group_app/UI/pages/home/home_page.dart';
import 'package:group_app/UI/pages/home/profile_page.dart';
import 'package:group_app/UI/widgets/appbar_widget.dart';
import 'package:group_app/UI/widgets/drawer_widget.dart';
import 'package:group_app/UI/widgets/navbar_widget.dart';
import 'package:group_app/l10n/app_localizations.dart';
import 'package:group_app/model/support/util/notifiers.dart';

class MainShell extends StatelessWidget {
  const MainShell({super.key});

  static const List<Widget> _tabs = [
    HomePage(),
    DashboardPage(),
    SizedBox.shrink(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ValueListenableBuilder<int>(
      valueListenable: selectedIndexNotifier,
      builder: (context, index, _) {
        final safeIndex = (index == 2 || index < 0 || index >= _tabs.length)
            ? 0
            : index;

        final title = switch (safeIndex) {
          0 => l10n.home,
          1 => l10n.createEventTitle,
          3 => l10n.profile,
          _ => l10n.appTitle,
        };

        return Scaffold(
          appBar: AppbarWidget(title: title),
          drawer: const DrawerWidget(),
          body: IndexedStack(
            index: safeIndex,
            children: _tabs,
          ),
          bottomNavigationBar: const NavbarWidget(),
        );
      },
    );
  }
}