import 'package:material_ui/material_ui.dart';

import '../app_spacing.dart';
import '../theme_helpers.dart';

AppBarTheme buildAppBarTheme(ColorScheme cs) {
  final barBackground = cs.isDark ? cs.surface : cs.primary;
  final barForeground = cs.isDark ? cs.onSurface : cs.onPrimary;

  return AppBarTheme(
    backgroundColor: barBackground,
    foregroundColor: barForeground,
    surfaceTintColor: Colors.transparent,
    elevation: 2,
    scrolledUnderElevation: 2,
    centerTitle: false,
    iconTheme: IconThemeData(color: barForeground),
    actionsIconTheme: IconThemeData(color: barForeground),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        bottom: Radius.circular(AppRadius.md),
      ),
    ),
  );
}
