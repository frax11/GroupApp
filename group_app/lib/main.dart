import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:group_app/UI/pages/auth/authentication_wrapper.dart';
import 'package:group_app/UI/theme/ui_themes.dart';
import 'package:group_app/firebase_options.dart';
import 'package:group_app/l10n/app_localizations.dart';
import 'package:group_app/model/support/util/notification_service.dart';
import 'package:group_app/model/support/util/notifiers.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await NotificationService.instance.init();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: isDarkModeNotifier,
      builder: (context, isDarkMode, _) {
        return ValueListenableBuilder<Locale>(
          valueListenable: localeNotifier,
          builder: (context, locale, _) {
            return MaterialApp(
              title: 'GroupApp',
              debugShowCheckedModeBanner: false,
              localizationsDelegates: [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
              ],
              supportedLocales: AppLocalizations.supportedLocales,
              locale: locale,
              theme: UIThemes.lightTheme,
              darkTheme: UIThemes.darkTheme,
              themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
              home: const AuthenticationWrapper(),
            );
          },
        );
      },
    );
  }
}