import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_color_scheme.dart';
import 'app_text_theme.dart';
import 'components/components.dart';

abstract final class AppTheme {
  static const String fontFamily = appFontFamily;

  static ThemeData get light =>
      kDebugMode ? _build(AppColorScheme.light, AppColors.light) : _light;
  static ThemeData get dark =>
      kDebugMode ? _build(AppColorScheme.dark, AppColors.dark) : _dark;

  static final ThemeData _light = _build(AppColorScheme.light, AppColors.light);
  static final ThemeData _dark = _build(AppColorScheme.dark, AppColors.dark);

  static const Color lightDrawerColor = AppColorScheme.lightDrawerColor;

  static ThemeData drawerPanel(Brightness brightness) {
    if (brightness == Brightness.dark) return dark;
    return kDebugMode
        ? _build(AppColorScheme.drawerPanel, AppColors.light)
        : _lightDrawerPanel;
  }

  static final ThemeData _lightDrawerPanel = _build(
    AppColorScheme.drawerPanel,
    AppColors.light,
  );

  static ThemeData _build(ColorScheme cs, AppColors appColors) {
    final text = buildTextTheme(cs);
    return ThemeData(
      useMaterial3: true,
      brightness: cs.brightness,
      colorScheme: cs,
      fontFamily: fontFamily,
      textTheme: text,
      scaffoldBackgroundColor: cs.surfaceDim,
      canvasColor: cs.surface,
      dividerColor: cs.outline,
      extensions: <ThemeExtension<dynamic>>[appColors],

      dividerTheme: buildDividerTheme(cs),
      progressIndicatorTheme: buildProgressIndicatorTheme(cs),
      textSelectionTheme: buildTextSelectionTheme(cs),
      checkboxTheme: buildCheckboxTheme(cs),
      radioTheme: buildRadioTheme(cs),
      switchTheme: buildSwitchTheme(cs),
      sliderTheme: buildSliderTheme(cs, text),
      segmentedButtonTheme: buildSegmentedButtonTheme(cs, text),
      tabBarTheme: buildTabBarTheme(cs, text),
      listTileTheme: buildListTileTheme(cs),
      expansionTileTheme: buildExpansionTileTheme(cs),
      popupMenuTheme: buildPopupMenuTheme(cs, text),
      menuTheme: buildMenuTheme(cs),
      tooltipTheme: buildTooltipTheme(cs, text),
      badgeTheme: buildBadgeTheme(cs),
      datePickerTheme: buildDatePickerTheme(cs, text),
      timePickerTheme: buildTimePickerTheme(cs, text),
      floatingActionButtonTheme: buildFloatingActionButtonTheme(cs),
      bottomSheetTheme: buildBottomSheetTheme(cs),
      filledButtonTheme: buildFilledButtonTheme(cs, text),
      outlinedButtonTheme: buildOutlinedButtonTheme(cs, text),
      textButtonTheme: buildTextButtonTheme(cs, text),
      inputDecorationTheme: buildInputDecorationTheme(cs, text),
      cardTheme: buildCardTheme(cs),
      appBarTheme: buildAppBarTheme(cs),
      navigationBarTheme: buildNavigationBarTheme(cs),
      drawerTheme: buildDrawerTheme(cs),
      navigationDrawerTheme: buildNavigationDrawerTheme(cs),
      chipTheme: buildChipTheme(cs, text),
      snackBarTheme: buildSnackBarTheme(cs, text),
      dialogTheme: buildDialogTheme(cs, text),
    );
  }
}
