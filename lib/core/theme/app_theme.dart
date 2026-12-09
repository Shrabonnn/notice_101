import 'package:flutter/material.dart';

import '../utils/app_sizes.dart';
import 'app_color.dart';

class AppTheme {
  ThemeData get light => _base(DefaultColor(), isDark: false);

  ThemeData get dark => _base(DarkColor(), isDark: true);

  ThemeData _base(AppColor color, {required bool isDark}) {
    final scheme =
        (isDark ? const ColorScheme.dark() : const ColorScheme.light())
            .copyWith(
              primary: color.primary,
              onPrimary: color.onPrimary,
              primaryContainer: color.primarySoft,
              onPrimaryContainer: color.primary,
              secondary: color.primary,
              onSecondary: color.onPrimary,
              surface: color.cardBackground,
              onSurface: color.textPrimary,
              onSurfaceVariant: color.textSecondary,
              outline: color.line,
              outlineVariant: color.line,
              error: color.error,
              onError: color.onPrimary,
            );

    return ThemeData(
      useMaterial3: true,
      brightness: isDark ? Brightness.dark : Brightness.light,
      extensions: [color],
      colorScheme: scheme,
      primaryColor: color.primary,
      scaffoldBackgroundColor: color.screenBackground,
      canvasColor: color.screenBackground,
      cardColor: color.cardBackground,
      dividerColor: color.line,

      appBarTheme: AppBarTheme(
        backgroundColor: color.screenBackground,
        foregroundColor: color.textPrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: color.textPrimary,
          fontSize: AppSizes.appBarTitle,
          fontWeight: FontWeight.w700,
        ),
      ),

      cardTheme: CardThemeData(
        color: color.cardBackground,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.cardRadius),
          side: BorderSide(color: color.line, width: 1.5),
        ),
      ),

      chipTheme: ChipThemeData(
        showCheckmark: false,
        backgroundColor: color.cardBackground,
        selectedColor: color.primary,
        labelStyle: TextStyle(
          color: color.textSecondary,
          fontSize: AppSizes.label,
          fontWeight: FontWeight.w500,
        ),
        secondaryLabelStyle: TextStyle(
          color: color.onPrimary,
          fontSize: AppSizes.label,
          fontWeight: FontWeight.w600,
        ),
        side: BorderSide(color: color.textSecondary),
        shape: const StadiumBorder(),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: color.primary,
          textStyle: const TextStyle(
            fontSize: AppSizes.label,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),

      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: color.primary,
          foregroundColor: color.onPrimary,
          minimumSize: const Size(0, AppSizes.buttonHeight),
          shape: const StadiumBorder(),
          textStyle: const TextStyle(
            fontSize: AppSizes.label,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),

      badgeTheme: BadgeThemeData(
        backgroundColor: color.error,
        textColor: color.onPrimary,
        textStyle: const TextStyle(
          fontSize: AppSizes.badge,
          fontWeight: FontWeight.w600,
        ),
      ),

      snackBarTheme: SnackBarThemeData(
        backgroundColor: color.textPrimary,
        contentTextStyle: TextStyle(
          color: color.screenBackground,
          fontSize: AppSizes.body,
        ),
        actionTextColor: color.snackAction,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.tileRadius),
        ),
      ),

      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: color.primary,
        refreshBackgroundColor: color.cardBackground,
      ),
    );
  }
}
