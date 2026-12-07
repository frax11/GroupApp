import 'package:flutter/material.dart';
import 'package:group_app/model/support/util/notifiers.dart';

class AppbarWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppbarWidget({this.title, super.key});
  final String? title;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: isDarkModeNotifier,
      builder: (context, isDarkMode, child) {
        return AppBar(
          title: Text(title!),
          centerTitle: true,
          actions: <Widget>[
            IconButton(
              icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
              onPressed: () =>
                  isDarkModeNotifier.value = !isDarkModeNotifier.value,
            ),
          ],
        );
      },
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
