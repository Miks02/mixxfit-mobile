import 'package:material_ui/material_ui.dart';

import '../app_spacing.dart';

TimePickerThemeData buildTimePickerTheme(ColorScheme cs, TextTheme text) {
  return TimePickerThemeData(
    backgroundColor: cs.surface,
    elevation: 8,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.xl),
    ),
    hourMinuteShape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.md),
    ),
    hourMinuteColor: WidgetStateColor.resolveWith(
      (states) => states.contains(WidgetState.selected)
          ? cs.primary
          : cs.surfaceContainerLowest,
    ),
    hourMinuteTextColor: WidgetStateColor.resolveWith(
      (states) =>
          states.contains(WidgetState.selected) ? cs.onPrimary : cs.onSurface,
    ),
    dialBackgroundColor: cs.surfaceContainerLowest,
    dialHandColor: cs.primary,
    dialTextColor: WidgetStateColor.resolveWith(
      (states) =>
          states.contains(WidgetState.selected) ? cs.onPrimary : cs.onSurface,
    ),
    dayPeriodColor: WidgetStateColor.resolveWith(
      (states) => states.contains(WidgetState.selected)
          ? cs.primary
          : Colors.transparent,
    ),
    dayPeriodTextColor: WidgetStateColor.resolveWith(
      (states) => states.contains(WidgetState.selected)
          ? cs.onPrimary
          : cs.onSurfaceVariant,
    ),
    dayPeriodBorderSide: BorderSide(color: cs.outline),
    entryModeIconColor: cs.onSurfaceVariant,
    helpTextStyle: text.labelLarge?.copyWith(color: cs.onSurfaceVariant),
  );
}
