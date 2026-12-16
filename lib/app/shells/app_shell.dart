import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/app/router/app_routes.dart';
import 'package:mixxfit/app/shells/custom_drawer.dart';
import 'package:mixxfit/shared/theme/app_spacing.dart';

class NavItemType {
  const NavItemType({
    required this.icon,
    required this.route,
    required this.routeIndex,
  });

  final FaIconData icon;
  final String route;
  final int routeIndex;
}

const navItems = [
  NavItemType(
    icon: FontAwesomeIcons.solidChartBar,
    route: AppRoutes.dashboard,
    routeIndex: 0,
  ),
  NavItemType(icon: FontAwesomeIcons.dumbbell, route: '', routeIndex: 1),
  NavItemType(icon: FontAwesomeIcons.weightScale, route: '', routeIndex: 2),
  NavItemType(icon: FontAwesomeIcons.utensils, route: '', routeIndex: 3),
  NavItemType(icon: FontAwesomeIcons.solidUser, route: '', routeIndex: 4),
];

class AppShell extends ConsumerWidget {
  const new({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      drawer: CustomDrawer(navigationShell: navigationShell),
      body: navigationShell,
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.sm),
          child: Row(
            spacing: 12,
            children: [
              Expanded(
                child: Material(
                  elevation:
                      FloatingActionButtonTheme.of(context).elevation ?? 6,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.xxl),
                  ),
                  color: NavigationBarTheme.of(context).backgroundColor,
                  clipBehavior: Clip.antiAlias,
                  child: Padding(
                    padding: EdgeInsets.all(AppSpacing.xxs),
                    child: Row(
                      children: [
                        for (final (_, item) in navItems.indexed)
                          NavItem(
                            icon: item.icon,
                            destination: item.route,
                            selected:
                                item.routeIndex == navigationShell.currentIndex,
                            onTap: () {
                              navigationShell.goBranch(item.routeIndex);
                            },
                          ),
                        Padding(
                          padding: EdgeInsets.all(AppSpacing.xxs),
                          child: Builder(
                            builder: (context) => IconButton(
                              onPressed: () =>
                                  Scaffold.of(context).openDrawer(),
                              icon: FaIcon(
                                FontAwesomeIcons.barsStaggered,
                                size: 20,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              FloatingActionButton(
                onPressed: () => {},
                child: FaIcon(FontAwesomeIcons.plus, size: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class NavItem extends StatelessWidget {
  const new({
    super.key,
    required this.icon,
    required this.destination,
    required this.selected,
    required this.onTap,
  });

  final bool selected;
  final FaIconData icon;
  final String destination;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final iconTheme = NavigationBarTheme.of(context).iconTheme
        ?.resolve({if (selected) WidgetState.selected});
    return Padding(
      padding: EdgeInsets.all(AppSpacing.xxs),
      child: IconButton(
        onPressed: onTap,
        icon: FaIcon(icon),
        color: iconTheme?.color,
        iconSize: iconTheme?.size,
      ),
    );
  }
}
