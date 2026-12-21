import 'package:material_ui/material_ui.dart';

import 'app_spacing.dart';

extension ThemeColors on ColorScheme {
  bool get isDark => brightness == Brightness.dark;
  Color get overlaySurface => isDark ? surface : surfaceContainerLow;

  Color get selection => isDark ? primary : onSurface;

  Color get menuSurface => isDark ? surfaceContainer : surfaceContainerLowest;
  Color get disabledFg => onSurface.withValues(alpha: 0.38);
  Color get disabledBg => onSurface.withValues(alpha: 0.12);
}

WidgetStateProperty<T> selected<T>(T on, T off) =>
    WidgetStateProperty.resolveWith(
      (states) => states.contains(WidgetState.selected) ? on : off,
    );

bool isDisabled(Set<WidgetState> s) => s.contains(WidgetState.disabled);
bool isSelected(Set<WidgetState> s) => s.contains(WidgetState.selected);

const buttonPadding = EdgeInsets.symmetric(
  horizontal: AppSpacing.xxl,
  vertical: AppSpacing.lg,
);
RoundedRectangleBorder get buttonShape =>
    RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.sm));
