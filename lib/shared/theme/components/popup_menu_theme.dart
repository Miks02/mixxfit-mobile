import 'package:material_ui/material_ui.dart';

import '../app_spacing.dart';
import '../theme_helpers.dart';

PopupMenuThemeData buildPopupMenuTheme(ColorScheme cs, TextTheme text) {
  return PopupMenuThemeData(
    color: cs.menuSurface,
    surfaceTintColor: Colors.transparent,
    elevation: 4,
    textStyle: text.bodyLarge,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.lg),
    ),
  );
}
