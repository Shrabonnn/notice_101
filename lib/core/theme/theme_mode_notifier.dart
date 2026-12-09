import 'package:flutter/material.dart';

// Selected theme. Changed by the toggle in the app bar.
final ValueNotifier<ThemeMode> themeModeNotifier = ValueNotifier(
  ThemeMode.system,
);
