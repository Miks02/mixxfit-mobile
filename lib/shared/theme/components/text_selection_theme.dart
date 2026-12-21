import 'package:material_ui/material_ui.dart';

import '../theme_helpers.dart';

TextSelectionThemeData buildTextSelectionTheme(ColorScheme cs) {
  return TextSelectionThemeData(
    cursorColor: cs.selection,
    selectionColor: cs.primary.withValues(alpha: 0.4),
    selectionHandleColor: cs.selection,
  );
}
