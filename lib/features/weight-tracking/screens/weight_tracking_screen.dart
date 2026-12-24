import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/features/weight-tracking/data/models/goal_type.dart';
import 'package:mixxfit/features/weight-tracking/widgets/current_goal.dart';
import 'package:mixxfit/features/weight-tracking/widgets/weight_history.dart';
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
          const CurrentGoal(
            currentWeight: 92,
            targetWeight: 82,
            startingWeight: 95,
            goalType: GoalType.gain,
          ),
          const WeightHistory(),
        ],
      ),
    );
  }
}
