import 'package:material_ui/material_ui.dart';

import '../theme_helpers.dart';

SliderThemeData buildSliderTheme(ColorScheme cs, TextTheme text) {
  return SliderThemeData(
    activeTrackColor: cs.primary,
    inactiveTrackColor: cs.outlineVariant,
    thumbColor: cs.selection,
    overlayColor: cs.primary.withValues(alpha: 0.2),
    activeTickMarkColor: cs.onPrimary,
    inactiveTickMarkColor: cs.onSurfaceVariant,
    valueIndicatorColor: cs.inverseSurface,
    valueIndicatorTextStyle: text.labelLarge?.copyWith(
      color: cs.onInverseSurface,
    ),
  );
}
