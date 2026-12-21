import 'package:material_ui/material_ui.dart';

import '../app_color_scheme.dart';
import '../app_spacing.dart';
import '../theme_helpers.dart';

DrawerThemeData buildDrawerTheme(ColorScheme cs) {
  return DrawerThemeData(
    backgroundColor: cs.isDark ? cs.surface : AppColorScheme.lightDrawerColor,
    surfaceTintColor: Colors.transparent,
    scrimColor: cs.scrim.withValues(alpha: 0.4),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.horizontal(
        right: Radius.circular(AppRadius.xl),
      ),
    ),
  );
}
