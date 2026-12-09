import 'package:flutter/material.dart';

/// Every size in the app. Values are logical px.
class AppSizes {
  AppSizes._();

  // =========================
  // Typography
  // =========================

  static const double appBarTitle = 22; // w700  "Notices"
  static const double emptyTitle = 20; //  w700  "No notices yet", error title
  static const double cardTitle = 16; //   w700 unread / w500 read
  static const double body =
      15; //        w400  expanded notice text, empty message
  static const double label = 14; //       w600  chip, "New", text buttons
  static const double meta = 13; //        w400  "2 h ago · Exams"
  static const double badge = 11; //       w600  unread count badge

  // =========================
  // Icons
  // =========================

  static const double icon = 22; //        icon inside the card tile
  static const double iconLarge = 48; //   empty / error illustration
  static const double menuHeaderHeight =
      32; // "Theme" / "Language" title in ⋮ menu
  // =========================
  // Padding
  // =========================

  static const double screenPadding = 16; // left/right of the screen
  static const double cardPadding = 16;
  static const double smallPadding = 8;

  static const EdgeInsets pagePadding = EdgeInsets.fromLTRB(
    screenPadding,
    8,
    screenPadding,
    24,
  );

  // =========================
  // Spacing
  // =========================

  static const double sectionGap = 24; // icon ↔ title on empty/error view
  static const double itemGap = 12; //    between cards, chips
  static const double smallGap = 6; //    title ↔ meta
  static const double tinyGap = 4;

  // =========================
  // Border Radius
  // =========================

  static const double chipRadius = 20;
  static const double tileRadius = 12; //  icon tile on the card
  static const double cardRadius = 14;
  static const double skeletonRadius = 8;

  // =========================
  // Fixed sizes
  // =========================

  static const double iconTile = 48; //        icon square on a card
  static const double skeletonTile = 64; //    big square on the skeleton row
  static const double skeletonBar = 16; //     height of a skeleton line
  static const double stateCircle = 112; //   circle on empty/error view
  static const double buttonHeight = 40;
}
