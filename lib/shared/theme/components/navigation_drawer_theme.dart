import 'package:material_ui/material_ui.dart';

import '../app_color_scheme.dart';
import '../theme_helpers.dart';

NavigationDrawerThemeData buildNavigationDrawerTheme(ColorScheme cs) {
  return NavigationDrawerThemeData(
    backgroundColor: cs.isDark ? cs.surface : AppColorScheme.lightDrawerColor,
    surfaceTintColor: Colors.transparent,
  );
}
