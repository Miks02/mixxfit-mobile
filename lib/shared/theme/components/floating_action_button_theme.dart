import 'package:material_ui/material_ui.dart';

FloatingActionButtonThemeData buildFloatingActionButtonTheme(ColorScheme cs) {
  return FloatingActionButtonThemeData(
    backgroundColor: cs.primary,
    foregroundColor: cs.onPrimary,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
  );
}
