import 'package:material_ui/material_ui.dart';

import '../app_palette.dart';
import '../theme_helpers.dart';

NavigationBarThemeData buildNavigationBarTheme(ColorScheme cs) {
  final navBackground = cs.isDark ? cs.surfaceContainer : cs.primary;
  final navIconColor = cs.isDark ? cs.primary : cs.onPrimary;

  final navSelectedColor = cs.isDark
      ? AppPalette.emerald400
      : AppPalette.emerald800;

  return NavigationBarThemeData(
    backgroundColor: navBackground,
    iconTheme: WidgetStateProperty.resolveWith(
      (states) => IconThemeData(
        color: states.contains(WidgetState.selected)
            ? navSelectedColor
            : navIconColor,
        size: 20,
      ),
    ),
  );
}
