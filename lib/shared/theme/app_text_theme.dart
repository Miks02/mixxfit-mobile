import 'package:material_ui/material_ui.dart';

const appFontFamily = 'Inter';
TextStyle _style(double size, double lineHeightPx, FontWeight weight) {
  return TextStyle(
    fontFamily: appFontFamily,
    fontSize: size,
    height: lineHeightPx / size,
    fontWeight: weight,
    letterSpacing: 0,
  );
}

TextTheme get baseTextTheme => TextTheme(
  displayLarge: _style(60, 60, FontWeight.w700),
  displayMedium: _style(48, 48, FontWeight.w600),
  displaySmall: _style(36, 40, FontWeight.w600),
  headlineLarge: _style(30, 36, FontWeight.w600),
  headlineMedium: _style(24, 32, FontWeight.w600),
  headlineSmall: _style(20, 28, FontWeight.w700),
  titleLarge: _style(20, 28, FontWeight.w600),
  titleMedium: _style(18, 28, FontWeight.w600),
  titleSmall: _style(16, 24, FontWeight.w600),
  bodyLarge: _style(16, 24, FontWeight.w400),
  bodyMedium: _style(14, 20, FontWeight.w400),
  bodySmall: _style(12, 16, FontWeight.w400),
  labelLarge: _style(14, 20, FontWeight.w500),

  labelMedium: _style(12, 16, FontWeight.w700).copyWith(letterSpacing: 0.3),
  labelSmall: _style(12, 16, FontWeight.w500),
);

TextTheme buildTextTheme(ColorScheme colors) => baseTextTheme.apply(
  bodyColor: colors.onSurface,
  displayColor: colors.onSurface,
);
