import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/app/shells/add_bottom_sheet.dart';
import 'package:mixxfit/shared/theme/theme.dart';

const _navItems = [
  _NavItemType(icon: FontAwesomeIcons.solidChartBar, routeIndex: 0),
  _NavItemType(icon: FontAwesomeIcons.dumbbell, routeIndex: 1),
  _NavItemType(icon: FontAwesomeIcons.weightScale, routeIndex: 2),
  _NavItemType(icon: FontAwesomeIcons.utensils, routeIndex: 3),
];

class BottomNavBar extends StatelessWidget {
  const new({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.xxl,
          vertical: AppSpacing.xs,
        ),
        child: Row(
          spacing: AppSpacing.md,
          children: [
            Expanded(
              child: Material(
                elevation: FloatingActionButtonTheme.of(context).elevation ?? 6,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.xxl),
                ),
                color: NavigationBarTheme.of(context).backgroundColor,
                clipBehavior: Clip.antiAlias,
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.xxs),
                  child: Row(
                    children: [
                      for (final item in _navItems)
                        _NavItem(
                          icon: item.icon,
                          selected:
                              item.routeIndex == navigationShell.currentIndex,
                          onTap: () =>
                              navigationShell.goBranch(item.routeIndex),
                        ),
                      // This widget sits under the Scaffold, so its context
                      // finds it: no Builder needed.
                      _NavItem(
                        icon: FontAwesomeIcons.barsStaggered,
                        selected: false,
                        onTap: () => Scaffold.of(context).openDrawer(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            FloatingActionButton(
              onPressed: () => AddBottomSheet.show(context),
              child: const FaIcon(FontAwesomeIcons.plus, size: 20),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItemType {
  const _NavItemType({required this.icon, required this.routeIndex});

  final FaIconData icon;
  final int routeIndex;
}

class _NavItem extends StatelessWidget {
  const new({required this.icon, required this.selected, required this.onTap});

  final FaIconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final iconTheme = NavigationBarTheme.of(context).iconTheme
        ?.resolve({if (selected) WidgetState.selected});
    final size = iconTheme?.size ?? 20;

    // Expanded: every item gets the same share of the pill, so the gaps
    // between icons are equal.
    return Expanded(
      // heightFactor: 1 = only as tall as the button. A plain Center grows to
      // the max height it is allowed, and the bottomNavigationBar slot allows
      // the whole screen.
      child: Center(
        heightFactor: 1,
        child: IconButton(
          onPressed: onTap,
          color: iconTheme?.color,
          iconSize: size,
          // FaIcon is only as wide as its glyph (a dumbbell is wider than a
          // scale), so put it in a square box: every button is the same size.
          icon: Padding(
            padding: const EdgeInsets.all(AppSpacing.sm),
            child: SizedBox.square(
              dimension: size,
              child: Center(child: FaIcon(icon)),
            ),
          ),
        ),
      ),
    );
  }
}
