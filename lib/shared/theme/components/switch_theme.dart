import 'package:material_ui/material_ui.dart';

import '../theme_helpers.dart';

SwitchThemeData buildSwitchTheme(ColorScheme cs) {
  return SwitchThemeData(
    trackColor: WidgetStateProperty.resolveWith(
      (s) => isDisabled(s)
          ? cs.disabledBg
          : isSelected(s)
          ? cs.primary
          : cs.surfaceContainerHighest,
    ),
    thumbColor: WidgetStateProperty.resolveWith(
      (s) => isDisabled(s)
          ? (isSelected(s) ? cs.surface : cs.disabledFg)
          : isSelected(s)
          ? cs.onPrimary
          : cs.outline,
    ),
    trackOutlineColor: WidgetStateProperty.resolveWith(
      (s) => isSelected(s)
          ? Colors.transparent
          : isDisabled(s)
          ? cs.disabledBg
          : cs.outline,
    ),
  );
}
