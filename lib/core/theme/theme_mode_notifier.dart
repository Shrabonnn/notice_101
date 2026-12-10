import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _themeKey = 'theme_mode';

// Selected theme. Changed by the toggle in the app bar.
final ValueNotifier<ThemeMode> themeModeNotifier = ValueNotifier(
  ThemeMode.system,
);

// Called once in main(): load the saved theme, then save every change.
Future<void> loadThemeMode() async {
  final prefs = SharedPreferencesAsync();
  final saved = await prefs.getString(_themeKey);
  themeModeNotifier.value = ThemeMode.values.firstWhere(
    (mode) => mode.name == saved,
    orElse: () => ThemeMode.system,
  );
  themeModeNotifier.addListener(
    () => prefs.setString(_themeKey, themeModeNotifier.value.name),
  );
}
