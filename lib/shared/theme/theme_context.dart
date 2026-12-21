import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

extension ThemeContext on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colors => theme.colorScheme;
  TextTheme get textStyles => theme.textTheme;
  AppColors get appColors => theme.extension<AppColors>()!;
  bool get isDark => theme.brightness == Brightness.dark;

  CardThemeData get cardTheme => CardTheme.of(this);
  AppBarThemeData get appBarTheme => AppBarTheme.of(this);
  ListTileThemeData get listTileTheme => ListTileTheme.of(this);
  BottomSheetThemeData get bottomSheetTheme => theme.bottomSheetTheme;
  NavigationBarThemeData get navigationBarTheme => NavigationBarTheme.of(this);
  FloatingActionButtonThemeData get floatingActionButtonTheme =>
      FloatingActionButtonTheme.of(this);
}
