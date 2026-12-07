import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:group_app/UI/pages/auth/login_page.dart';
import 'package:group_app/UI/pages/wrapper.dart';
import 'package:group_app/firebase_options.dart';
import 'package:group_app/l10n/app_localizations.dart';
import 'package:group_app/model/support/util/notifiers.dart';
import 'package:group_app/UI/theme/ui_themes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ValueListenableBuilder<bool>(
        valueListenable: isDarkModeNotifier,
        builder: (context, isDarkMode, child) {
          return ValueListenableBuilder<Locale>(
            valueListenable: localeNotifier,
            builder: (context, locale, child) {
              return MaterialApp(
                title: "GroupApp",
                localizationsDelegates: [
                  AppLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                supportedLocales: [Locale('en', 'UK'), Locale('it', 'IT')],
                locale: locale,
                debugShowCheckedModeBanner: false,
                theme: UIThemes.lightTheme,
                darkTheme: UIThemes.darkTheme,
                themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
                home: Wrapper(),
              );
            },
          );
        },
      ),
    );
  }
}
