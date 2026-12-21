import 'package:material_ui/material_ui.dart';

import '../app_spacing.dart';
import '../theme_helpers.dart';

SegmentedButtonThemeData buildSegmentedButtonTheme(
  ColorScheme cs,
  TextTheme text,
) {
  return SegmentedButtonThemeData(
    style: ButtonStyle(
      backgroundColor: WidgetStateProperty.resolveWith(
        (s) => !isSelected(s)
            ? Colors.transparent
            : isDisabled(s)
            ? cs.disabledBg
            : cs.primary,
      ),
      foregroundColor: WidgetStateProperty.resolveWith(
        (s) => isDisabled(s)
            ? cs.disabledFg
            : isSelected(s)
            ? cs.onPrimary
            : cs.onSurface,
      ),
      iconColor: WidgetStateProperty.resolveWith(
        (s) => isDisabled(s)
            ? cs.disabledFg
            : isSelected(s)
            ? cs.onPrimary
            : cs.onSurface,
      ),
      side: WidgetStatePropertyAll(BorderSide(color: cs.outline)),
      textStyle: WidgetStatePropertyAll(
        text.labelLarge?.copyWith(fontWeight: FontWeight.w600),
      ),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
      ),
    ),
  );
}
