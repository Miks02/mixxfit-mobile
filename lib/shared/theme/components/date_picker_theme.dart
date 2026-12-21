import 'package:material_ui/material_ui.dart';

import '../app_spacing.dart';
import '../theme_helpers.dart';

DatePickerThemeData buildDatePickerTheme(ColorScheme cs, TextTheme text) {
  return DatePickerThemeData(
    backgroundColor: cs.surface,
    surfaceTintColor: Colors.transparent,
    elevation: 8,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.xl),
    ),
    headerBackgroundColor: cs.primary,
    headerForegroundColor: cs.onPrimary,
    headerHeadlineStyle: text.headlineMedium,
    headerHelpStyle: text.labelLarge,
    weekdayStyle: text.bodySmall?.copyWith(
      color: cs.onSurfaceVariant,
      fontWeight: FontWeight.w600,
    ),
    dayStyle: text.bodyMedium,
    dayForegroundColor: WidgetStateProperty.resolveWith(
      (states) => states.contains(WidgetState.selected)
          ? cs.onPrimary
          : states.contains(WidgetState.disabled)
          ? cs.onSurface.withValues(alpha: 0.38)
          : cs.onSurface,
    ),
    dayBackgroundColor: selected(cs.primary, Colors.transparent),
    dayOverlayColor: WidgetStatePropertyAll(cs.primary.withValues(alpha: 0.12)),
    todayForegroundColor: selected(cs.onPrimary, cs.selection),
    todayBackgroundColor: selected(cs.primary, Colors.transparent),
    todayBorder: BorderSide(color: cs.selection),
    yearForegroundColor: selected(cs.onPrimary, cs.onSurface),
    yearBackgroundColor: selected(cs.primary, Colors.transparent),
    rangePickerBackgroundColor: cs.surface,
    rangePickerHeaderBackgroundColor: cs.primary,
    rangePickerHeaderForegroundColor: cs.onPrimary,
    rangeSelectionBackgroundColor: cs.primary.withValues(alpha: 0.3),
    dividerColor: cs.outlineVariant,
  );
}
