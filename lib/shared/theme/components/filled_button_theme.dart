import 'package:material_ui/material_ui.dart';

import '../theme_helpers.dart';

FilledButtonThemeData buildFilledButtonTheme(ColorScheme cs, TextTheme text) {
  return FilledButtonThemeData(
    style: FilledButton.styleFrom(
      backgroundColor: cs.primary,
      foregroundColor: cs.onPrimary,
      disabledBackgroundColor: cs.primary.withValues(alpha: 0.5),
      disabledForegroundColor: cs.onPrimary.withValues(alpha: 0.5),
      textStyle: text.titleMedium,
      padding: buttonPadding,
      shape: buttonShape,
    ),
  );
}
