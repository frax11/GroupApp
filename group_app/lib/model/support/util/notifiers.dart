import 'package:material_ui/material_ui.dart';

ValueNotifier<int> selectedIndexNotifier = ValueNotifier<int>(0);
ValueNotifier<bool> isDarkModeNotifier = ValueNotifier<bool>(false);
ValueNotifier<Locale> localeNotifier = ValueNotifier(Locale('it', 'IT'));
