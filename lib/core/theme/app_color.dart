import 'package:flutter/material.dart';

class AppColor extends ThemeExtension<AppColor> {
  AppColor({
    required this.primary,
    required this.onPrimary,
    required this.primarySoft,
    required this.screenBackground,
    required this.cardBackground,
    required this.textPrimary,
    required this.textSecondary,
    required this.line,
    required this.skeleton,
    required this.error,
    required this.errorBackground,
    required this.snackAction,
  });

  /// Brand cyan: chips, "New" label, links, buttons.
  final Color primary;

  /// Text/icon on a [primary] background.
  final Color onPrimary;

  /// Soft cyan wash: icon tile behind the notice icon, empty-state circle.
  final Color primarySoft;

  /// Page background.
  final Color screenBackground;

  /// Cards.
  final Color cardBackground;

  /// Titles, body text.
  final Color textPrimary;

  /// Meta line ("2 h ago · Exams"), hints, unselected chip.
  final Color textSecondary;

  /// Card border, chip border.
  final Color line;

  /// Grey blocks of the loading skeleton.
  final Color skeleton;

  /// Red: unread badge, errors.
  final Color error;

  /// Soft red circle behind the error icon.
  final Color errorBackground;

  /// "RETRY" on the snackbar.
  final Color snackAction;

  @override
  AppColor copyWith({
    Color? primary,
    Color? onPrimary,
    Color? primarySoft,
    Color? screenBackground,
    Color? cardBackground,
    Color? textPrimary,
    Color? textSecondary,
    Color? line,
    Color? skeleton,
    Color? error,
    Color? errorBackground,
    Color? snackAction,
  }) {
    return AppColor(
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      primarySoft: primarySoft ?? this.primarySoft,
      screenBackground: screenBackground ?? this.screenBackground,
      cardBackground: cardBackground ?? this.cardBackground,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      line: line ?? this.line,
      skeleton: skeleton ?? this.skeleton,
      error: error ?? this.error,
      errorBackground: errorBackground ?? this.errorBackground,
      snackAction: snackAction ?? this.snackAction,
    );
  }

  @override
  AppColor lerp(covariant ThemeExtension<AppColor>? other, double t) {
    if (other is! AppColor) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppColor(
      primary: l(primary, other.primary),
      onPrimary: l(onPrimary, other.onPrimary),
      primarySoft: l(primarySoft, other.primarySoft),
      screenBackground: l(screenBackground, other.screenBackground),
      cardBackground: l(cardBackground, other.cardBackground),
      textPrimary: l(textPrimary, other.textPrimary),
      textSecondary: l(textSecondary, other.textSecondary),
      line: l(line, other.line),
      skeleton: l(skeleton, other.skeleton),
      error: l(error, other.error),
      errorBackground: l(errorBackground, other.errorBackground),
      snackAction: l(snackAction, other.snackAction),
    );
  }
}

/// Light: palette from the brief (#0891B2 #E6F6FA #0F2530 #E5484D).
class DefaultColor extends AppColor {
  DefaultColor()
    : super(
        primary: const Color(0xFF0891B2),
        onPrimary: const Color(0xFFFFFFFF),
        primarySoft: const Color(0xFFE6F6FA),
        screenBackground: const Color(0xFFFFFFFF),
        cardBackground: const Color(0xFFFFFFFF),
        textPrimary: const Color(0xFF0F2530),
        textSecondary: const Color(0xFF6B7A90),
        line: const Color(0xFFE1E5EE),
        skeleton: const Color(0xFFE1E5EE),
        error: const Color(0xFFE5484D),
        errorBackground: const Color(0xFFFBE4E4),
        snackAction: const Color(0xFFF5A35C),
      );
}

/// Dark: navy #0F2530 becomes the background, cyan is lifted to stay readable.
class DarkColor extends AppColor {
  DarkColor()
    : super(
        primary: const Color(0xFF38BDD8),
        onPrimary: const Color(0xFF0F2530),
        primarySoft: const Color(0xFF16323F),
        screenBackground: const Color(0xFF0F2530),
        cardBackground: const Color(0xFF132C38),
        textPrimary: const Color(0xFFE6F6FA),
        textSecondary: const Color(0xFF9DB3BF),
        line: const Color(0xFF24414F),
        skeleton: const Color(0xFF24414F),
        error: const Color(0xFFF07167),
        errorBackground: const Color(0xFF3A2328),
        snackAction: const Color(0xFFF5A35C),
      );
}
