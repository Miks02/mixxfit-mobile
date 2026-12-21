import 'package:material_ui/material_ui.dart';

import '../theme_helpers.dart';

OutlinedButtonThemeData buildOutlinedButtonTheme(
  ColorScheme cs,
  TextTheme text,
) {
  return OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: cs.onSurface,
      side: BorderSide(color: cs.outlineVariant),
      textStyle: text.titleMedium,
      padding: buttonPadding,
      shape: buttonShape,
    ),
  );
}
