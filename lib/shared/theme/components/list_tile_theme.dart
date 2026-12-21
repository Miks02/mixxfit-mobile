import 'package:material_ui/material_ui.dart';

import '../app_spacing.dart';
import '../app_text_theme.dart';
import '../theme_helpers.dart';

ListTileThemeData buildListTileTheme(ColorScheme cs) {
  return ListTileThemeData(
    iconColor: cs.isDark ? cs.onSurfaceVariant : cs.onPrimary,
    textColor: cs.isDark ? cs.onSurface : cs.onPrimary,
    titleTextStyle: baseTextTheme.titleSmall,
    subtitleTextStyle: baseTextTheme.bodySmall,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppSpacing.xxl),
    ),
  );
}
