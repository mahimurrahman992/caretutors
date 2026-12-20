import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color primary = Color(0xFFE4572E);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color success = Color(0xFF2F7A57);
  static const Color rating = Color(0xFFF2A93B);
  static const Color danger = Color(0xFFD64545);
  static const Color white = Color(0xFFFFFFFF);
  static const Color transparent = Color(0x00000000);

  static const Color lightBackground = Color(0xFFF5F2EC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceAlt = Color(0xFFEFEAE1);
  static const Color lightText = Color(0xFF17161B);
  static const Color lightMuted = Color(0xFF85807A);
  static const Color lightBorder = Color(0xFFE6E0D5);
  static const Color lightShimmerBase = Color(0xFFEAE4DA);
  static const Color lightShimmerHighlight = Color(0xFFF7F3EC);

  static const Color darkBackground = Color(0xFF111013);
  static const Color darkSurface = Color(0xFF1B1A1E);
  static const Color darkSurfaceAlt = Color(0xFF242228);
  static const Color darkText = Color(0xFFF3EFE8);
  static const Color darkMuted = Color(0xFF9A958D);
  static const Color darkBorder = Color(0xFF2C2A30);
  static const Color darkShimmerBase = Color(0xFF222026);
  static const Color darkShimmerHighlight = Color(0xFF2E2C33);

  static bool isDark(BuildContext context) => Theme.of(context).brightness == Brightness.dark;

  static Color background(BuildContext context) => isDark(context) ? darkBackground : lightBackground;

  static Color surface(BuildContext context) => isDark(context) ? darkSurface : lightSurface;

  static Color surfaceAlt(BuildContext context) => isDark(context) ? darkSurfaceAlt : lightSurfaceAlt;

  static Color text(BuildContext context) => isDark(context) ? darkText : lightText;

  static Color muted(BuildContext context) => isDark(context) ? darkMuted : lightMuted;

  static Color border(BuildContext context) => isDark(context) ? darkBorder : lightBorder;

  static Color shimmerBase(BuildContext context) => isDark(context) ? darkShimmerBase : lightShimmerBase;

  static Color shimmerHighlight(BuildContext context) => isDark(context) ? darkShimmerHighlight : lightShimmerHighlight;
}
