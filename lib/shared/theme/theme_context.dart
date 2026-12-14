import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

extension ThemeContext on BuildContext {
  /// Material roles: `context.colors.primary`, `.surface`, `.onSurface`...
  ColorScheme get colors => Theme.of(this).colorScheme;

  /// Type scale: `context.textStyles.headlineSmall`...
  TextTheme get textStyles => Theme.of(this).textTheme;

  /// MixxFit semantic colors: `context.appColors.success`...
  AppColors get appColors => Theme.of(this).extension<AppColors>()!;
}
