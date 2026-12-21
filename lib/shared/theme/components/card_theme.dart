import 'package:material_ui/material_ui.dart';

import '../app_spacing.dart';

CardThemeData buildCardTheme(ColorScheme cs) {
  return CardThemeData(
    color: cs.surface,
    surfaceTintColor: Colors.transparent,
    elevation: 4,
    margin: EdgeInsets.zero,
    clipBehavior: Clip.antiAlias,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.md),
    ),
  );
}
