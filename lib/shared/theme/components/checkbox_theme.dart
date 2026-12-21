import 'package:material_ui/material_ui.dart';

import '../app_spacing.dart';
import '../theme_helpers.dart';

CheckboxThemeData buildCheckboxTheme(ColorScheme cs) {
  return CheckboxThemeData(
    fillColor: WidgetStateProperty.resolveWith(
      (s) => !isSelected(s)
          ? Colors.transparent
          : isDisabled(s)
          ? cs.disabledFg
          : cs.primary,
    ),
    checkColor: WidgetStateProperty.resolveWith(
      (s) => isDisabled(s) ? cs.surface : cs.onPrimary,
    ),
    side: WidgetStateBorderSide.resolveWith(
      (s) => isSelected(s)
          ? BorderSide.none
          : BorderSide(
              color: isDisabled(s) ? cs.disabledFg : cs.onSurfaceVariant,
              width: 2,
            ),
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.xs),
    ),
  );
}
