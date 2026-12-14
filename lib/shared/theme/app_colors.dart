import 'package:material_ui/material_ui.dart';

import 'accent_color.dart';
import 'app_palette.dart';

/// Semantic colors from the web app that [ColorScheme] has no role for,
/// plus a set of generic [AccentColor]s.
///
/// Nothing here is named after a feature. A widget takes a color as a
/// parameter and the screen picks one: `StatTile(accent: app.amber)`,
/// `ChartLegendDot(color: app.violet.color)`. Deleting a feature never leaves
/// an unused color behind.
///
/// Access with `context.appColors`.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.success,
    required this.onSuccess,
    required this.successContainer,
    required this.onSuccessContainer,
    required this.warning,
    required this.onWarning,
    required this.info,
    required this.onInfo,
    required this.confirm,
    required this.onConfirm,
    required this.amber,
    required this.teal,
    required this.violet,
    required this.green,
    required this.neutral,
  });

  /// Success icons and fills (snackbar). Light: emerald-700 (white text on it
  /// 5.5:1). For small success TEXT on a surface use [successContainer] +
  /// [onSuccessContainer] (a pill): plain green text on the page is < 4.5:1.
  final Color success;
  final Color onSuccess;

  /// Success hover/background tint. Web: emerald-50 / emerald-700.
  final Color successContainer;
  final Color onSuccessContainer;

  /// Warning icon. Web: amber-500.
  final Color warning;
  final Color onWarning;

  /// Info icon/snackbar. Light: blue-600 (white text on it 5.2:1).
  final Color info;
  final Color onInfo;

  /// Confirm action button (the web's `buttonType="primary"`). Web: emerald-500.
  final Color confirm;
  final Color onConfirm;

  // Generic accents: for badges, chart series, legend dots. The brand
  // yellow is not here: use `context.colors.primary`.
  final AccentColor amber;
  final AccentColor teal;
  final AccentColor violet;
  final AccentColor green;
  final AccentColor neutral; // gray: "no particular hue"

  /// All accents, e.g. to color N chart series in order.
  List<AccentColor> get accents => [amber, teal, violet, green, neutral];

  /// Accent with the container as a light wash of [hue] over the card
  /// [surface].
  static AccentColor _accent(
    Color color,
    Color hue,
    Color surface,
    double alpha,
  ) => AccentColor(
    color: color,
    container: Color.alphaBlend(hue.withValues(alpha: alpha), surface),
  );

  // Getters (not `static final`) so hot reload picks up edits immediately.
  static AppColors get light {
    // 18% hue over the slate-200 card. Strong shades are 600/700: the 500s
    // are under 3:1 on the light card.
    AccentColor a(Color color, Color hue) =>
        _accent(color, hue, AppPalette.slate200, .18);
    return AppColors(
      success: AppPalette.emerald700,
      onSuccess: AppPalette.white,
      successContainer: AppPalette.emerald50,
      onSuccessContainer: AppPalette.emerald700,
      warning: AppPalette.amber500,
      onWarning: AppPalette.slate800,
      info: AppPalette.blue600,
      onInfo: AppPalette.white,
      confirm: AppPalette.emerald500,
      onConfirm: AppPalette.white,
      amber: a(AppPalette.amber700, AppPalette.amber500),
      teal: a(AppPalette.teal700, AppPalette.teal500),
      violet: a(AppPalette.violet600, AppPalette.violet500),
      green: a(AppPalette.green700, AppPalette.green500),
      neutral: a(AppPalette.slate700, AppPalette.slate500),
    );
  }

  /// Dark theme (the web has none): neutral grays, tinted containers.
  static AppColors get dark {
    // 16% hue over the neutral-900 card (like other containers).
    AccentColor a(Color color) =>
        _accent(color, color, AppPalette.neutral900, .16);
    return AppColors(
      success: AppPalette.emerald400,
      onSuccess: AppPalette.neutral950,
      successContainer: Color.alphaBlend(
        AppPalette.emerald400.withValues(alpha: 0.16),
        AppPalette.neutral900,
      ),
      onSuccessContainer: AppPalette.emerald200,
      warning: AppPalette.amber400,
      onWarning: AppPalette.neutral950,
      info: AppPalette.blue400,
      onInfo: AppPalette.neutral950,
      confirm: AppPalette.emerald500,
      onConfirm: AppPalette.white,
      amber: a(AppPalette.amber400),
      teal: a(AppPalette.teal500),
      violet: a(AppPalette.violet500),
      green: a(AppPalette.green500),
      neutral: a(AppPalette.neutral400),
    );
  }

  // Value equality: without it every rebuild of MaterialApp produces a
  // "different" ThemeData and triggers a needless theme animation.
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AppColors &&
          success == other.success &&
          onSuccess == other.onSuccess &&
          successContainer == other.successContainer &&
          onSuccessContainer == other.onSuccessContainer &&
          warning == other.warning &&
          onWarning == other.onWarning &&
          info == other.info &&
          onInfo == other.onInfo &&
          confirm == other.confirm &&
          onConfirm == other.onConfirm &&
          amber == other.amber &&
          teal == other.teal &&
          violet == other.violet &&
          green == other.green &&
          neutral == other.neutral;

  @override
  int get hashCode => Object.hashAll([
    success,
    onSuccess,
    successContainer,
    onSuccessContainer,
    warning,
    onWarning,
    info,
    onInfo,
    confirm,
    onConfirm,
    amber,
    teal,
    violet,
    green,
    neutral,
  ]);

  @override
  AppColors copyWith({
    Color? success,
    Color? onSuccess,
    Color? successContainer,
    Color? onSuccessContainer,
    Color? warning,
    Color? onWarning,
    Color? info,
    Color? onInfo,
    Color? confirm,
    Color? onConfirm,
    AccentColor? amber,
    AccentColor? teal,
    AccentColor? violet,
    AccentColor? green,
    AccentColor? neutral,
  }) {
    return AppColors(
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
      successContainer: successContainer ?? this.successContainer,
      onSuccessContainer: onSuccessContainer ?? this.onSuccessContainer,
      warning: warning ?? this.warning,
      onWarning: onWarning ?? this.onWarning,
      info: info ?? this.info,
      onInfo: onInfo ?? this.onInfo,
      confirm: confirm ?? this.confirm,
      onConfirm: onConfirm ?? this.onConfirm,
      amber: amber ?? this.amber,
      teal: teal ?? this.teal,
      violet: violet ?? this.violet,
      green: green ?? this.green,
      neutral: neutral ?? this.neutral,
    );
  }

  @override
  AppColors lerp(covariant ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    Color c(Color a, Color b) => Color.lerp(a, b, t)!;
    AccentColor x(AccentColor a, AccentColor b) => AccentColor.lerp(a, b, t);
    return AppColors(
      success: c(success, other.success),
      onSuccess: c(onSuccess, other.onSuccess),
      successContainer: c(successContainer, other.successContainer),
      onSuccessContainer: c(onSuccessContainer, other.onSuccessContainer),
      warning: c(warning, other.warning),
      onWarning: c(onWarning, other.onWarning),
      info: c(info, other.info),
      onInfo: c(onInfo, other.onInfo),
      confirm: c(confirm, other.confirm),
      onConfirm: c(onConfirm, other.onConfirm),
      amber: x(amber, other.amber),
      teal: x(teal, other.teal),
      violet: x(violet, other.violet),
      green: x(green, other.green),
      neutral: x(neutral, other.neutral),
    );
  }
}
