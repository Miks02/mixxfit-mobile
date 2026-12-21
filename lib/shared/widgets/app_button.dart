import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/shared/theme/theme.dart';

enum AppButtonVariant { standard, success, danger, info, ghost }

class AppButton extends StatelessWidget {
  const new({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.standard,
    this.icon,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final FaIconData? icon;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final cs = context.colors;
    final app = context.appColors;

    final (background, foreground) = switch (variant) {
      AppButtonVariant.standard => (cs.primary, cs.onPrimary),
      AppButtonVariant.success => (app.success, app.onSuccess),
      AppButtonVariant.danger => (cs.error, cs.onError),
      AppButtonVariant.info => (app.info, app.onInfo),
      AppButtonVariant.ghost => (Colors.transparent, cs.onSurface),
    };
    final isDisabled = isLoading || onPressed == null;
    final disabledForeground = foreground.withValues(alpha: 0.5);

    return FilledButton.icon(
      onPressed: isDisabled ? null : onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: background,
        foregroundColor: foreground,
        disabledBackgroundColor: background.withValues(alpha: background.a / 2),
        disabledForegroundColor: disabledForeground,
        elevation: 0,
        side: variant == AppButtonVariant.ghost
            ? BorderSide(
                color: cs.primary.withValues(alpha: isDisabled ? 0.5 : 1),
              )
            : null,
      ),
      icon: isLoading
          ? SizedBox.square(
              dimension: 18,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: disabledForeground,
              ),
            )
          : icon == null
          ? null
          : FaIcon(icon, size: 18),
      label: Text(label),
    );
  }
}
