import 'package:flutter/material.dart';

/// Selected theme (system / light / dark).
/// PHASE 1: plain ValueNotifier. Phase 2 makes it a Riverpod provider + saves it.
final ValueNotifier<ThemeMode> themeModeNotifier = ValueNotifier(
  ThemeMode.system,
);
