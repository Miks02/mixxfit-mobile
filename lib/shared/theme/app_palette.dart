import 'package:material_ui/material_ui.dart';

/// Raw Tailwind colors used by the MixxFit web app (mixxfit-web).
///
/// Names follow Tailwind (`slate200` == `slate-200`). Hex values are the
/// sRGB values the web app itself hardcodes (e.g. `#eab308`, `#cbd5e1`).
///
/// DO NOT use these directly in widgets. Use `context.colors` (ColorScheme)
/// or `context.appColors` (AppColors) so light/dark themes keep working.
abstract final class AppPalette {
  static const Color white = Color(0xFFFFFFFF);

  // Slate: neutrals (text, surfaces, borders). Web `gray-*` is merged here.
  static const Color slate50 = Color(0xFFF8FAFC);
  static const Color slate100 = Color(0xFFF1F5F9);
  static const Color slate200 = Color(0xFFE2E8F0);
  static const Color slate300 = Color(0xFFCBD5E1);
  static const Color slate500 = Color(0xFF64748B);
  static const Color slate700 = Color(0xFF334155);
  static const Color slate800 = Color(0xFF1E293B);

  // Neutral: DARK THEME ONLY. True gray with no blue tint (slate reads navy
  // when dark). The web has no dark mode, so these are not web colors.
  static const Color neutral100 = Color(0xFFF5F5F5);
  static const Color neutral300 = Color(0xFFD4D4D4);
  static const Color neutral400 = Color(0xFFA3A3A3);
  static const Color neutral500 = Color(0xFF737373);
  static const Color neutral700 = Color(0xFF404040);
  static const Color neutral800 = Color(0xFF262626);
  static const Color neutral900 = Color(0xFF171717);
  static const Color neutral950 = Color(0xFF0A0A0A);

  // Yellow: brand (header, nav, modal headers, default button, chart bars).
  static const Color yellow400 = Color(0xFFFACC15);
  static const Color yellow500 = Color(0xFFEAB308);
  static const Color yellow600 = Color(0xFFCA8A04);

  // Amber: secondary button, focus rings, badges, warning.
  static const Color amber100 = Color(0xFFFEF3C7);
  static const Color amber200 = Color(0xFFFDE68A);
  static const Color amber400 = Color(0xFFFBBF24);
  static const Color amber500 = Color(0xFFF59E0B);
  static const Color amber700 = Color(0xFFB45309);

  // Emerald: success / confirm.
  static const Color emerald50 = Color(0xFFECFDF5);
  static const Color emerald200 = Color(0xFFA7F3D0);
  static const Color emerald400 = Color(0xFF34D399);
  static const Color emerald500 = Color(0xFF10B981);
  static const Color emerald700 = Color(0xFF047857);
  static const Color emerald800 = Color(0xFF065F46); // selected nav icon

  // Red: errors / danger.
  static const Color red50 = Color(0xFFFEF2F2);
  static const Color red200 = Color(0xFFFECACA);
  static const Color red400 = Color(0xFFF87171);
  static const Color red600 = Color(0xFFDC2626);
  static const Color red700 = Color(0xFFB91C1C);
  static const Color red900 = Color(0xFF7F1D1D); // logout on the amber drawer

  // Blue: info.
  static const Color blue400 = Color(0xFF60A5FA);
  static const Color blue600 = Color(0xFF2563EB);

  // Accent hues (AppColors.teal / violet / green). The 600/700 shades are
  // the light-theme strong colors (not on web; the 500s are < 3:1 there).
  static const Color teal500 = Color(0xFF14B8A6);
  static const Color teal700 = Color(0xFF0F766E);
  static const Color violet500 = Color(0xFF8B5CF6);
  static const Color violet600 = Color(0xFF7C3AED);
  static const Color green500 = Color(0xFF22C55E);
  static const Color green700 = Color(0xFF15803D);
}
