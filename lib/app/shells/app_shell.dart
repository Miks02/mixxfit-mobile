import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/app/shells/bottom_nav_bar.dart';
import 'package:mixxfit/app/shells/custom_drawer.dart';

class AppShell extends ConsumerWidget {
  final StatefulNavigationShell navigationShell;

  const new({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      extendBody: true,
      drawer: CustomDrawer(navigationShell: navigationShell),
      body: navigationShell,
      bottomNavigationBar: BottomNavBar(navigationShell: navigationShell),
    );
  }
}
