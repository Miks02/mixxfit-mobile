import 'package:material_ui/material_ui.dart';

import 'accent_color.dart';
import 'app_palette.dart';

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
    required this.red,
  });

  final Color success;
  final Color onSuccess;

  final Color successContainer;
  final Color onSuccessContainer;

  final Color warning;
  final Color onWarning;

  final Color info;
  final Color onInfo;

  final Color confirm;
  final Color onConfirm;

  final AccentColor amber;
  final AccentColor teal;
  final AccentColor violet;
  final AccentColor green;
  final AccentColor neutral;
  final AccentColor red;

  List<AccentColor> get accents => [amber, teal, violet, green, neutral];

  static AccentColor _accent(
    Color color,
    Color hue,
    Color surface,
    double alpha,
  ) => AccentColor(
    color: color,
    container: Color.alphaBlend(hue.withValues(alpha: alpha), surface),
  );

  static AppColors get light {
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
      red: a(AppPalette.red700, AppPalette.red400),
    );
  }

  static AppColors get dark {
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
      red: a(AppPalette.red400),
    );
  }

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
    AccentColor? red,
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
      red: red ?? this.red,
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
      red: x(neutral, other.red),
    );
  }
}
