import 'package:material_ui/material_ui.dart';

ProgressIndicatorThemeData buildProgressIndicatorTheme(ColorScheme cs) {
  return ProgressIndicatorThemeData(
    color: cs.primary,
    linearTrackColor: cs.outlineVariant,
    circularTrackColor: cs.outlineVariant,
  );
}
