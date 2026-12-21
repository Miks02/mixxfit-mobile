import 'package:material_ui/material_ui.dart';

import '../app_spacing.dart';

TextButtonThemeData buildTextButtonTheme(ColorScheme cs, TextTheme text) {
  return TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: cs.onSurface,
      overlayColor: cs.secondary,
      textStyle: text.labelLarge?.copyWith(fontWeight: FontWeight.w600),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
    ),
  );
}
