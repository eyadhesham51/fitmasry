import 'package:flutter/material.dart';

/// Color tokens from the FitMasry Figma variables.
abstract final class AppColors {
  static const primary = Color(0xFFFF6B2C); // brand/primary
  static const primarySoft = Color(0xFFFFEDE3); // brand/primary-soft
  static const navy = Color(0xFF0F1B2D); // brand/navy
  static const navySoft = Color(0xFFE8ECF4); // brand/navy-soft
  static const goldSoft = Color(0xFFFFF4D9); // brand/gold-soft
  static const gold = Color(0xFFF5B841);
  static const textPrimary = Color(0xFF0F1B2D);
  static const textSecondary = Color(0xFF6B7686);
  static const onDark = Color(0xFFFFFFFF);
  static const card = Color(0xFFFFFFFF); // surface/card
  static const border = Color(0xFFE4E7EC); // surface/border
  static const bg = Color(0xFFF6F7F9); // surface/bg
  static const protein = Color(0xFF4F7CFF); // macro/protein
  static const carbs = Color(0xFFF5B841); // macro/carbs
  static const fat = Color(0xFFFF6B2C); // macro/fat
  static const success = Color(0xFF22A06B);
  static const successSoft = Color(0xFFE3F6EC);
  static const danger = Color(0xFFE5484D);
  static const dangerSoft = Color(0xFFFDE8E8);
}

/// Text styles from the Figma type ramp (Cairo).
/// Cairo is bundled in assets/fonts (SIL Open Font License), so text looks
/// the same offline, on emulators and on the web.
const String appFont = 'Cairo';

abstract final class AppText {
  static TextStyle _cairo(
    double size,
    FontWeight w,
    double h, [
    Color c = AppColors.textPrimary,
  ]) => TextStyle(
    fontFamily: appFont,
    fontSize: size,
    fontWeight: w,
    height: h,
    color: c,
  );

  static TextStyle get display => _cairo(30, FontWeight.w700, 1.2);
  static TextStyle get h1 => _cairo(24, FontWeight.w700, 1.3);
  static TextStyle get h2 => _cairo(18, FontWeight.w600, 1.4);
  static TextStyle get bodyLarge => _cairo(16, FontWeight.w500, 1.5);
  static TextStyle get body =>
      _cairo(14, FontWeight.w400, 1.5, AppColors.textSecondary);
  static TextStyle get label => _cairo(13, FontWeight.w600, 1.3);
  static TextStyle get caption =>
      _cairo(12, FontWeight.w400, 1.5, AppColors.textSecondary);
  static TextStyle get button =>
      _cairo(16, FontWeight.w700, 1.3, AppColors.onDark);
}

ThemeData buildTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      surface: AppColors.bg,
    ),
    scaffoldBackgroundColor: AppColors.bg,
  );
  return base.copyWith(
    textTheme: base.textTheme.apply(
      fontFamily: appFont,
      bodyColor: AppColors.textPrimary,
      displayColor: AppColors.textPrimary,
    ),
    splashFactory: InkRipple.splashFactory,
  );
}
