import 'package:flutter/material.dart';

import 'app_color.dart';

extension ThemeExt on BuildContext {
  AppColor get appColor =>
      Theme.of(this).extension<AppColor>() ?? DefaultColor();

  bool get isDark => Theme.of(this).brightness == Brightness.dark;
}
