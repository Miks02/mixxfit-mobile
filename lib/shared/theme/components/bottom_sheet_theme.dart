import 'package:material_ui/material_ui.dart';

import '../app_spacing.dart';
import '../theme_helpers.dart';

BottomSheetThemeData buildBottomSheetTheme(ColorScheme cs) {
  return BottomSheetThemeData(
    backgroundColor: cs.overlaySurface,
    surfaceTintColor: Colors.transparent,
    modalBarrierColor: cs.scrim.withValues(alpha: 0.4),
    showDragHandle: true,
    dragHandleColor: cs.outline,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
    ),
  );
}
