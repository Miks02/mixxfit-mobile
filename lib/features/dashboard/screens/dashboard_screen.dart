import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/features/dashboard/widgets/quick_actions.dart';
import 'package:mixxfit/features/dashboard/widgets/recent_workouts.dart';
import 'package:mixxfit/features/dashboard/widgets/stat_card.dart';
import 'package:mixxfit/features/dashboard/widgets/statistics.dart';
import 'package:mixxfit/shared/theme/theme.dart';
import 'package:mixxfit/shared/utils/list_bottom_padding.dart';
import 'package:mixxfit/shared/widgets/custom_app_bar.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          CustomAppBar(
            title: "Dashboard",
            subtitle: "My fitness analytics",
            actions: [
              IconButton(
                onPressed: () {},
                icon: CircleAvatar(
                  child: Text(
                    "MN",
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ),
            ],
          ),
          Statistics(
            cards: [
              StatCard(
                title: "Last Workout",
                value: "13. dec 2026",
                accent: context.appColors.neutral,
                iconData: FontAwesomeIcons.dumbbell,
              ),
              StatCard(
                title: "Workout Streak",
                value: "5 Days",
                accent: context.appColors.teal,
                iconData: FontAwesomeIcons.boltLightning,
              ),
              StatCard(
                title: "Current Weight",
                value: "95 KG",
                accent: context.appColors.violet,
                iconData: FontAwesomeIcons.weightScale,
              ),
              StatCard(
                title: "Daily Calories",
                value: "2562 kCal",
                accent: context.appColors.amber,
                iconData: FontAwesomeIcons.fire,
              ),
            ],
          ),
          QuickActions(),
          RecentWorkouts(),
          SliverPadding(
            padding: EdgeInsets.only(bottom: listBottomPadding(context)),
          ),
        ],
      ),
    );
  }
}
