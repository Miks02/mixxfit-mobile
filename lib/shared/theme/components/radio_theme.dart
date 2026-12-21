import 'package:material_ui/material_ui.dart';

import '../theme_helpers.dart';

RadioThemeData buildRadioTheme(ColorScheme cs) {
  return RadioThemeData(
    fillColor: WidgetStateProperty.resolveWith(
      (s) => isDisabled(s)
          ? cs.disabledFg
          : isSelected(s)
          ? cs.selection
          : cs.onSurfaceVariant,
    ),
  );
}
