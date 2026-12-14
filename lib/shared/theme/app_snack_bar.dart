import 'package:material_ui/material_ui.dart';

import 'app_spacing.dart';
import 'theme_context.dart';

/// Mirrors the web's `.success-snackbar`, `.error-snackbar`,
/// `.warning-snackbar` and `.info-snackbar` (icon + bold title + message).
enum AppSnackBarType { success, error, warning, info }

extension AppSnackBar on BuildContext {
  /// [title] defaults to an English label per type ("Success", "Error"...);
  /// pass a localized one when the app is translated.
  void showAppSnackBar(
    String message, {
    AppSnackBarType type = AppSnackBarType.info,
    String? title,
  }) {
    final colors = this.colors;
    final appColors = this.appColors;

    final (
      Color background,
      Color foreground,
      IconData icon,
      String defaultTitle,
    ) = switch (type) {
      AppSnackBarType.success => (
        appColors.success,
        appColors.onSuccess,
        Icons.check_rounded,
        'Success',
      ),
      AppSnackBarType.error => (
        colors.error,
        colors.onError,
        Icons.highlight_off_rounded,
        'Error',
      ),
      AppSnackBarType.warning => (
        appColors.warning,
        appColors.onWarning,
        Icons.warning_amber_rounded,
        'Warning',
      ),
      AppSnackBarType.info => (
        appColors.info,
        appColors.onInfo,
        Icons.info_outline_rounded,
        'Info',
      ),
    };

    ScaffoldMessenger.of(this)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: background,
          content: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: foreground),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title ?? defaultTitle,
                      style: textStyles.titleMedium?.copyWith(
                        color: foreground,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      message,
                      style: textStyles.bodyMedium?.copyWith(
                        color: foreground,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
  }
}
