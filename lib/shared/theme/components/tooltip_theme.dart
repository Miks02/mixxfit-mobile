import 'package:material_ui/material_ui.dart';

import '../app_spacing.dart';

TooltipThemeData buildTooltipTheme(ColorScheme cs, TextTheme text) {
  return TooltipThemeData(
    decoration: BoxDecoration(
      color: cs.inverseSurface,
      borderRadius: BorderRadius.circular(AppRadius.sm),
    ),
    textStyle: text.bodySmall?.copyWith(color: cs.onInverseSurface),
  );
}
