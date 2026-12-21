import 'package:material_ui/material_ui.dart';

import '../app_spacing.dart';

SnackBarThemeData buildSnackBarTheme(ColorScheme cs, TextTheme text) {
  return SnackBarThemeData(
    behavior: SnackBarBehavior.floating,
    backgroundColor: cs.inverseSurface,
    contentTextStyle: text.bodyLarge?.copyWith(
      color: cs.onInverseSurface,
      fontWeight: FontWeight.w600,
    ),
    actionTextColor: cs.onInverseSurface,
    elevation: 6,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.lg),
    ),
  );
}
