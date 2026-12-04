import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const Color kAccent = Color(0xFF2F5D8A);
const Color kAccentStrong = Color(0xFF1B3A5B);
const Color kAccentLight = Color(0xFF6D9CC4);

Color kAccentGlow() => kAccent.withValues(alpha: 0.28);

const Color kLightBg = Color(0xFFF7F8FA);
const Color kLightSurface = Color(0xFFFFFFFF);
const Color kLightText = Color(0xFF0E1A2B);
const Color kLightMuted = Color(0xFF55657A);
const Color kLightFooter = Color(0xFF0B1524);

const Color kDarkBg = Color(0xFF070C14);
const Color kDarkSurface = Color(0xFF101A29);
const Color kDarkText = Color(0xFFEAF0F7);
const Color kDarkMuted = Color(0xFF93A4B8);
const Color kDarkFooter = Color(0xFF04070C);

class PortfolioColors {
  PortfolioColors._({
    required this.bg,
    required this.surface,
    required this.text,
    required this.muted,
    required this.footer,
    required this.cardBorder,
    required this.headerScrim,
  });

  final Color bg;
  final Color surface;
  final Color text;
  final Color muted;
  final Color footer;
  final Color cardBorder;
  final Color headerScrim;

  static PortfolioColors light() => PortfolioColors._(
        bg: kLightBg,
        surface: kLightSurface,
        text: kLightText,
        muted: kLightMuted,
        footer: kLightFooter,
        cardBorder: kAccent.withValues(alpha: 0.18),
        headerScrim: kLightBg.withValues(alpha: 0.82),
      );

  static PortfolioColors dark() => PortfolioColors._(
        bg: kDarkBg,
        surface: kDarkSurface,
        text: kDarkText,
        muted: kDarkMuted,
        footer: kDarkFooter,
        cardBorder: kAccent.withValues(alpha: 0.25),
        headerScrim: kDarkBg.withValues(alpha: 0.82),
      );
}

extension PortfolioColorsX on BuildContext {
  PortfolioColors get colors {
    final scheme = Theme.of(this).colorScheme;
    return scheme.brightness == Brightness.dark
        ? PortfolioColors.dark()
        : PortfolioColors.light();
  }
}

const Color kContactGradientEnd = Color(0xFF3C6E9E);

LinearGradient contactGradient() => const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [kAccentStrong, kAccent, kContactGradientEnd],
    );

ThemeData buildTheme(Brightness brightness) {
  final base = ThemeData(brightness: brightness, useMaterial3: true);
  final textTheme = GoogleFonts.poppinsTextTheme(base.textTheme);
  final isDark = brightness == Brightness.dark;

  final scheme = ColorScheme.fromSeed(
    seedColor: kAccent,
    brightness: brightness,
    primary: kAccent,
    onPrimary: Colors.white,
    surface: isDark ? kDarkSurface : kLightSurface,
    onSurface: isDark ? kDarkText : kLightText,
    error: const Color(0xFFB3261E),
  );

  return base.copyWith(
    colorScheme: scheme,
    scaffoldBackgroundColor: isDark ? kDarkBg : kLightBg,
    textTheme: textTheme,
    dividerColor: Colors.transparent,
    splashFactory: InkSparkle.splashFactory,
  );
}