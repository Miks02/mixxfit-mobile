import 'package:flutter/widgets.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/features/weight-tracking/models/goal_type.dart';
import 'package:mixxfit/features/weight-tracking/widgets/current_goal.dart';
import 'package:mixxfit/shared/widgets/custom_app_bar.dart';

class WeightTrackingScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          CustomAppBar(
            title: "Weight Tracking",
            subtitle: "Weight log history and progress",
            actions: [
              IconButton(
                onPressed: () {},
                icon: FaIcon(FontAwesomeIcons.bullseye),
              ),
            ],
          ),
          CurrentGoal(
            currentWeight: 110,
            targetWeight: 115,
            startingWeight: 110,
            goalType: GoalType.gain,
          ),
        ],
      ),
    );
  }
}
