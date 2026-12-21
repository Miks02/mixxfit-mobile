import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/shared/theme/app_spacing.dart';
import 'package:mixxfit/shared/theme/theme.dart';

class CurrentGoal extends StatelessWidget {
  const new({
    super.key,
    required this.currentWeight,
    required this.targetWeight,
    required this.startingWeight,
  });

  final double startingWeight;
  final double currentWeight;
  final double targetWeight;

  @override
  Widget build(BuildContext context) {
    final chipColor = isGoalSucceeding(currentWeight, targetWeight)
        ? context.appColors.successContainer
        : context.colors.errorContainer;

    final chipTextColor = isGoalSucceeding(currentWeight, targetWeight)
        ? context.appColors.onSuccessContainer
        : context.colors.onErrorContainer;

    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          spacing: AppSpacing.md,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Current Weight"),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "$currentWeight",
                  style: Theme.of(context).textTheme.displayLarge,
                ),
                Container(
                  decoration: BoxDecoration(
                    color: chipColor,
                    borderRadius: BorderRadius.circular(AppSpacing.md),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.sm,
                    ),
                    child: Text(
                      "+${startingWeight - currentWeight} kg",
                      style: Theme.of(context).textTheme.labelSmall!.copyWith(
                        color: chipTextColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [Text("Target: $targetWeight"), Text("Keep going!")],
            ),
            LinearProgressIndicator(
              value: 0.7, // vrednost od 0.0 do 1.0
              minHeight: 8,
              borderRadius: BorderRadius.circular(4),
              backgroundColor: Colors.grey.shade300,
            ),
          ],
        ),
      ),
    );
  }

  bool isGoalSucceeding(double currentWeight, double targetWeight) {
    if (currentWeight < targetWeight) return true;
    return false;
  }
}
