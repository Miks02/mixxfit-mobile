import 'package:material_ui/material_ui.dart';

/// Bottom padding for scrolling pages: what the Scaffold reserves at the
/// bottom (the floating pill nav, via `extendBody`, plus system insets) and
/// a little breathing room, so the last item isn't hidden behind the pill.
double listBottomPadding(BuildContext context) =>
    MediaQuery.paddingOf(context).bottom + 24;
