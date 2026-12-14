/// Spacing scale (padding, gaps, insets) in logical pixels.
///
/// Use these instead of raw numbers so the app's "breathing room" can be
/// tuned in one place:
/// `EdgeInsets.all(AppSpacing.lg)`, `SizedBox(height: AppSpacing.sm)`.
abstract final class AppSpacing {
  static const double xxs = 2; // hairline gaps (title → subtitle)
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16; // default screen/card padding
  static const double xl = 20;
  static const double xxl = 24; // section gaps, button padding
  static const double xxxl = 28; // drawer row inset, section header top
}

/// Corner radius scale. `BorderRadius.circular(AppRadius.md)`.
abstract final class AppRadius {
  static const double xs = 4; // checkbox, chart bars
  static const double sm = 6; // buttons (web rounded-md)
  static const double md = 8; // cards, inputs, chips (web rounded-lg)
  static const double lg = 12; // menus, snackbars, list groups
  static const double xl = 16; // dialogs, sheets, drawer
  static const double xxl = 28; // auth sheet
}
