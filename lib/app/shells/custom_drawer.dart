import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/features/auth/providers/auth_notifier.dart';
import 'package:mixxfit/shared/theme/theme.dart';

class CustomDrawer extends ConsumerWidget {
  const new({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    void navigateRoute(int index) {
      Navigator.pop(context);
      navigationShell.goBranch(index);
    }

    return NavigationDrawer(
      header: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.xl,
              AppSpacing.xl,
              AppSpacing.xl,
              AppSpacing.lg,
            ),
            child: Image.asset(
              context.colors.brightness == Brightness.dark
                  ? 'assets/images/mixxfit_logo_dark.png'
                  : 'assets/images/mixxfit_logo.png',
              width: 150,
            ),
          ),
          Divider(indent: AppSpacing.lg, endIndent: AppSpacing.lg),
        ],
      ),
      footer: SafeArea(
        child: Column(
          spacing: AppSpacing.md,
          children: [
            Divider(indent: AppSpacing.lg, endIndent: AppSpacing.lg),
            Padding(
              padding: const EdgeInsets.only(
                left: AppSpacing.md,
                right: AppSpacing.md,
                bottom: AppSpacing.xl,
              ),
              child: ListTile(
                onTap: () => ref.read(authProvider.notifier).logout(),
                splashColor: context.colors.onErrorContainer,
                leading: FaIcon(
                  FontAwesomeIcons.arrowRightFromBracket,
                  color: context.colors.error,
                ),
                title: Text(
                  "Logout",
                  style: Theme.of(context).listTileTheme.titleTextStyle
                      ?.copyWith(color: context.colors.error),
                ),
              ),
            ),
          ],
        ),
      ),

      children: [
        Column(
          children: [
            _DrawerItem(
              label: 'Dashboard',
              subtitle: "My fitness analytics",
              icon: FontAwesomeIcons.chartArea,
              selected: false,
              onTap: () => navigateRoute(0),
            ),
            _DrawerItem(
              label: 'Workouts',
              subtitle: "Workout and progress tracking",
              icon: FontAwesomeIcons.dumbbell,
              selected: false,
              onTap: () => navigateRoute(1),
            ),
            _DrawerItem(
              label: 'Exercise Library',
              subtitle: "List of all available exercises",
              icon: FontAwesomeIcons.bookOpen,
              selected: false,
              onTap: () => navigateRoute(2),
            ),
            _DrawerItem(
              label: 'Weight Tracking',
              subtitle: "Daily weight tracking",
              icon: FontAwesomeIcons.weightScale,
              selected: false,
              onTap: () => navigateRoute(3),
            ),
            _DrawerItem(
              label: 'Nutrition',
              subtitle: "Calorie calculator and meal logging",
              icon: FontAwesomeIcons.utensils,
              selected: false,
              onTap: () => navigateRoute(4),
            ),
            _DrawerItem(
              label: 'Profile And Settings',
              subtitle: "Personal settings",
              icon: FontAwesomeIcons.gear,
              selected: false,
              onTap: () => navigateRoute(5),
            ),
          ],
        ),
      ],
    );
  }
}

class _DrawerItem extends StatelessWidget {
  const new({
    super.key,
    required this.label,
    required this.selected,
    required this.icon,
    required this.onTap,
    this.subtitle,
  });

  final String label;
  final bool selected;
  final FaIconData icon;
  final String? subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: AppSpacing.md, right: AppSpacing.md),
      child: ListTile(
        leading: FaIcon(icon, size: 20),
        subtitle: subtitle != null ? Text(subtitle!) : null,
        title: Text(label),
        onTap: onTap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.xxl),
        ),
      ),
    );
  }
}
