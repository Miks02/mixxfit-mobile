import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/features/weight-tracking/data/models/goal_type.dart';
import 'package:mixxfit/shared/theme/theme.dart';

class _ChipColors {
  final Color chipColor;
  final Color chipTextColor;

  new({required this.chipColor, required this.chipTextColor});
}

class CurrentGoal extends StatelessWidget {
  const new({
    super.key,
    required this.currentWeight,
    required this.targetWeight,
    required this.startingWeight,
    required this.goalType,
  });

  final double startingWeight;
  final double currentWeight;
  final double targetWeight;
  final GoalType goalType;

  @override
  Widget build(BuildContext context) {
    final colors = _getChipColor(
      currentWeight,
      targetWeight,
      goalType,
      context,
    );

    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          spacing: AppSpacing.xxs,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Current Weight"),
            Column(
              spacing: AppSpacing.md,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "$currentWeight",
                      style: context.textStyles.displayLarge,
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: colors.chipColor,
                        borderRadius: BorderRadius.circular(AppSpacing.md),
                      ),
                      child: weightDelta(currentWeight, startingWeight) == 0
                          ? null
                          : Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.md,
                                vertical: AppSpacing.sm,
                              ),
                              child: Text(
                                "${currentWeight - startingWeight} kg",
                                style: context.textStyles.labelSmall!.copyWith(
                                  color: colors.chipTextColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Target: $targetWeight"),
                    Text("Keep going!"),
                  ],
                ),
                LinearProgressIndicator(
                  value:
                      (startingWeight - currentWeight) /
                      (startingWeight - targetWeight),
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(4),
                  backgroundColor: Colors.grey.shade300,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  double weightDelta(double currentWeight, double startingWeight) {
    return currentWeight - startingWeight;
  }

  _ChipColors _getChipColor(
    double currentWeight,
    double targetWeight,
    GoalType goalType,
    BuildContext context,
  ) {
    if (goalType == GoalType.maintain) {
      return _ChipColors(
        chipColor: context.colors.primaryContainer,
        chipTextColor: context.colors.onPrimaryContainer,
      );
    }

    final chipColor = _isGoalSucceeding(currentWeight, targetWeight, goalType)
        ? context.appColors.successContainer
        : context.colors.errorContainer;

    final chipTextColor =
        _isGoalSucceeding(currentWeight, targetWeight, goalType)
        ? context.appColors.onSuccessContainer
        : context.colors.onErrorContainer;

    return _ChipColors(chipColor: chipColor, chipTextColor: chipTextColor);
  }

  bool _isGoalSucceeding(
    double currentWeight,
    double targetWeight,
    GoalType goalType,
  ) {
    if (currentWeight < targetWeight && goalType == GoalType.lose) return true;
    if (currentWeight < targetWeight && goalType == GoalType.lose) return true;
    return false;
  }
}
