import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../theme/theme_ext.dart';
import '../theme/theme_mode_notifier.dart';
import '../utils/app_sizes.dart';

/// Sun / moon button. Shows the mode you will switch TO.
class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    return IconButton(
      tooltip: isDark ? 'menu.light_mode'.tr() : 'menu.dark_mode'.tr(),
      onPressed: () =>
          themeModeNotifier.value = isDark ? ThemeMode.light : ThemeMode.dark,
      // Smooth spin + fade between the two icons.
      icon: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        transitionBuilder: (child, anim) => RotationTransition(
          turns: Tween(begin: 0.75, end: 1.0).animate(anim),
          child: FadeTransition(opacity: anim, child: child),
        ),
        child: Icon(
          isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
          key: ValueKey(isDark),
          color: context.appColor.textSecondary,
        ),
      ),
    );
  }
}

/// Small outlined pill: "বাং" in English mode, "EN" in Bangla mode.
class LanguageToggleButton extends StatelessWidget {
  const LanguageToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final color = context.appColor;
    final isBangla = context.locale.languageCode == 'bn';
    return Tooltip(
      message: 'menu.language'.tr(),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSizes.chipRadius),
        onTap: () => context.setLocale(Locale(isBangla ? 'en' : 'bn')),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.smallPadding,
            vertical: AppSizes.tinyGap,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSizes.chipRadius),
            border: Border.all(color: color.line, width: 1.5),
          ),
          child: Text(
            isBangla ? 'EN' : 'বাং',
            style: TextStyle(
              color: color.textSecondary,
              fontSize: AppSizes.meta,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}
