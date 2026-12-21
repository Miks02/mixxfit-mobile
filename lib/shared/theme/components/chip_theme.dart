import 'package:material_ui/material_ui.dart';

import '../app_spacing.dart';

ChipThemeData buildChipTheme(ColorScheme cs, TextTheme text) {
  return ChipThemeData(
    backgroundColor: cs.secondaryContainer,
    selectedColor: cs.primary,
    disabledColor: cs.secondaryContainer.withValues(alpha: 0.5),
    checkmarkColor: cs.onPrimary,

    labelStyle: text.labelLarge?.copyWith(
      fontWeight: FontWeight.w600,
      color: WidgetStateColor.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? cs.onPrimary
            : cs.onSecondaryContainer,
      ),
    ),
    iconTheme: IconThemeData(color: cs.onSecondaryContainer, size: 18),
    padding: const EdgeInsets.symmetric(
      horizontal: AppSpacing.md,
      vertical: AppSpacing.xs,
    ),
    side: BorderSide.none,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.md),
    ),
  );
}
