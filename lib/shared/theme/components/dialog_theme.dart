import 'package:material_ui/material_ui.dart';

import '../app_spacing.dart';

DialogThemeData buildDialogTheme(ColorScheme cs, TextTheme text) {
  return DialogThemeData(
    backgroundColor: cs.surface,
    surfaceTintColor: Colors.transparent,
    elevation: 8,
    barrierColor: cs.scrim.withValues(alpha: 0.4),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.xl),
    ),
    titleTextStyle: text.titleMedium?.copyWith(
      fontWeight: FontWeight.w700,
      color: cs.onSurface,
    ),
    contentTextStyle: text.bodyLarge?.copyWith(color: cs.onSurface),
  );
}
