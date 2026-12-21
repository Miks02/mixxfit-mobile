import 'package:material_ui/material_ui.dart';

import '../app_spacing.dart';
import '../theme_helpers.dart';

InputDecorationThemeData buildInputDecorationTheme(
  ColorScheme cs,
  TextTheme text,
) {
  OutlineInputBorder inputBorder(Color color, [double width = 1]) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadius.md),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  return InputDecorationThemeData(
    filled: true,
    fillColor: cs.surfaceContainerLowest,
    isDense: true,
    contentPadding: const EdgeInsets.symmetric(
      horizontal: AppSpacing.md,
      vertical: 10,
    ),
    floatingLabelBehavior: FloatingLabelBehavior.always,
    labelStyle: text.labelMedium?.copyWith(color: cs.onSurfaceVariant),
    floatingLabelStyle: text.labelMedium?.copyWith(color: cs.onSurfaceVariant),

    hintStyle: text.bodyMedium?.copyWith(
      color: cs.isDark ? cs.onSurfaceVariant : cs.outline,
    ),
    helperStyle: text.bodySmall?.copyWith(color: cs.onSurfaceVariant),
    errorStyle: text.bodySmall?.copyWith(color: cs.error),
    prefixIconColor: cs.onSurfaceVariant,
    suffixIconColor: cs.onSurfaceVariant,
    border: inputBorder(cs.outlineVariant),
    enabledBorder: inputBorder(cs.outlineVariant),
    focusedBorder: inputBorder(cs.secondary, 2),
    errorBorder: inputBorder(cs.error),
    focusedErrorBorder: inputBorder(cs.error, 2),
    disabledBorder: inputBorder(cs.outlineVariant.withValues(alpha: 0.5)),
  );
}
