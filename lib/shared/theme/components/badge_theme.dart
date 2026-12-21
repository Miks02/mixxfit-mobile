import 'package:material_ui/material_ui.dart';

BadgeThemeData buildBadgeTheme(ColorScheme cs) {
  return BadgeThemeData(backgroundColor: cs.error, textColor: cs.onError);
}
