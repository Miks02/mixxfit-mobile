import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/shared/theme/theme.dart';

/// Opens [screen] on top of the current one (it gets a back arrow).
///
/// The screen builds its own Scaffold + AppTopBar. The current Theme is
/// carried over, so a theme set locally above the Navigator's child
/// (like the demo's dark-mode toggle) still applies on the new screen.
Future<T?> pushScreen<T>(
  BuildContext context,
  Widget screen, {
  bool fullscreenDialog = false,
}) {
  final theme = context.theme;
  return Navigator.of(context).push<T>(
    MaterialPageRoute(
      fullscreenDialog: fullscreenDialog,
      builder: (_) => Theme(data: theme, child: screen),
    ),
  );
}
