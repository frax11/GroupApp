import 'package:flutter/material.dart';
import 'package:group_app/UI/pages/home/home_page.dart';
import 'package:group_app/UI/pages/auth/login_page.dart';
import 'package:group_app/UI/pages/home/profile_page.dart';
import 'package:group_app/UI/pages/auth/register_page.dart';
import 'package:group_app/model/support/util/notifiers.dart';
import 'package:group_app/UI/widgets/navbar_widget.dart';

List<Widget> pages = [HomePage(), ProfilePage(), LoginPage(), RegisterPage()];

class WidgetTree extends StatelessWidget {
  const WidgetTree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const NavbarWidget(),
      body: ValueListenableBuilder(
        valueListenable: selectedIndexNotifier,
        builder: (BuildContext context, int pageSelected, _) {
          return pages[pageSelected];
        },
      ),
    );
  }
}
