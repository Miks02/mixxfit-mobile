import 'package:material_ui/material_ui.dart';

import '../theme_helpers.dart';

TabBarThemeData buildTabBarTheme(ColorScheme cs, TextTheme text) {
  return TabBarThemeData(
    labelColor: cs.isDark ? cs.primary : cs.onSurface,
    unselectedLabelColor: cs.onSurfaceVariant,
    labelStyle: text.titleSmall,
    unselectedLabelStyle: text.titleSmall?.copyWith(
      fontWeight: FontWeight.w500,
    ),
    indicatorColor: cs.selection,
    indicatorSize: TabBarIndicatorSize.label,
    dividerColor: cs.outlineVariant,
    overlayColor: WidgetStatePropertyAll(cs.primary.withValues(alpha: 0.12)),
  );
}
