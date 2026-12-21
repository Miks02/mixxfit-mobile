import 'package:material_ui/material_ui.dart';

import 'app_palette.dart';

abstract final class AppColorScheme {
  static const lightDrawerColor = AppPalette.yellow500;
  static ColorScheme get drawerPanel => light.copyWith(
    surface: lightDrawerColor,
    surfaceDim: lightDrawerColor,
    surfaceContainerLow: lightDrawerColor,
    onSurface: AppPalette.slate800,
    onSurfaceVariant: AppPalette.slate700,
    primary: AppPalette.slate800,
    onPrimary: lightDrawerColor,
    outlineVariant: AppPalette.yellow600,
    error: AppPalette.red900,
  );

  static ColorScheme get light => ColorScheme(
    brightness: Brightness.light,

    primary: AppPalette.yellow500,
    onPrimary: AppPalette.slate800,
    primaryContainer: AppPalette.yellow400,
    onPrimaryContainer: AppPalette.slate800,
    inversePrimary: AppPalette.yellow600,
    secondary: AppPalette.amber400,
    onSecondary: AppPalette.slate800,
    secondaryContainer: AppPalette.amber100,
    onSecondaryContainer: AppPalette.amber700,

    error: AppPalette.red700,
    onError: AppPalette.white,
    errorContainer: AppPalette.red50,
    onErrorContainer: AppPalette.red700,

    surface: AppPalette.slate200,
    onSurface: AppPalette.slate800,

    onSurfaceVariant: AppPalette.slate700,

    surfaceDim: Color.alphaBlend(
      AppPalette.slate300.withValues(alpha: 0.8),
      AppPalette.white,
    ),
    surfaceBright: AppPalette.white,
    surfaceContainerLowest: AppPalette.white,
    surfaceContainerLow: AppPalette.slate50,
    surfaceContainer: AppPalette.slate100,
    surfaceContainerHigh: AppPalette.slate300,
    surfaceContainerHighest: AppPalette.slate300,

    outline: AppPalette.slate500,
    outlineVariant: AppPalette.slate300,
    inverseSurface: AppPalette.slate800,
    onInverseSurface: AppPalette.slate100,
    scrim: AppPalette.slate700,
    shadow: Colors.black,
    surfaceTint: Colors.transparent,
  );

  static ColorScheme get dark => ColorScheme(
    brightness: Brightness.dark,
    primary: AppPalette.yellow500,
    onPrimary: AppPalette.neutral950,
    primaryContainer: AppPalette.yellow600,
    onPrimaryContainer: AppPalette.neutral950,
    inversePrimary: AppPalette.yellow600,
    secondary: AppPalette.amber400,
    onSecondary: AppPalette.neutral950,
    secondaryContainer: _tint(AppPalette.amber400),
    onSecondaryContainer: AppPalette.amber200,
    error: AppPalette.red400,
    onError: AppPalette.neutral950,
    errorContainer: _tint(AppPalette.red400),
    onErrorContainer: AppPalette.red200,
    surface: AppPalette.neutral900,
    onSurface: AppPalette.neutral100,
    onSurfaceVariant: AppPalette.neutral400,
    surfaceDim: AppPalette.neutral950,
    surfaceBright: AppPalette.neutral700,
    surfaceContainerLowest: AppPalette.neutral950,
    surfaceContainerLow: AppPalette.neutral900,
    surfaceContainer: AppPalette.neutral800,
    surfaceContainerHigh: AppPalette.neutral800,
    surfaceContainerHighest: AppPalette.neutral700,
    outline: AppPalette.neutral500,
    outlineVariant: AppPalette.neutral700,
    inverseSurface: AppPalette.neutral100,
    onInverseSurface: AppPalette.neutral900,
    scrim: Colors.black,
    shadow: Colors.black,
    surfaceTint: Colors.transparent,
  );

  static Color _tint(Color accent) =>
      Color.alphaBlend(accent.withValues(alpha: 0.16), AppPalette.neutral900);
}
