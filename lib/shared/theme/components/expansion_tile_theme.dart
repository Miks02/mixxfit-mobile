import 'package:material_ui/material_ui.dart';

ExpansionTileThemeData buildExpansionTileTheme(ColorScheme cs) {
  return ExpansionTileThemeData(
    iconColor: cs.onSurface,
    textColor: cs.onSurface,
    collapsedIconColor: cs.onSurfaceVariant,
    collapsedTextColor: cs.onSurface,
    shape: const Border(),
    collapsedShape: const Border(),
  );
}
