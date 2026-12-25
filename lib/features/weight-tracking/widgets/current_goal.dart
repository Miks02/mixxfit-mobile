import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/features/weight-tracking/data/models/goal_type.dart';
import 'package:mixxfit/features/weight-tracking/providers/active_goal_notifier.dart';
import 'package:mixxfit/shared/theme/theme.dart';
import 'package:mixxfit/shared/widgets/app_button.dart';

class _ChipColors {
  final Color chipColor;
  final Color chipTextColor;

  new({required this.chipColor, required this.chipTextColor});
}

class CurrentGoal extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goal = ref.watch(activeGoalProvider);

    return goal.when(
      data: (g) {
        if (g.goal == null) {
          return const _NoActiveGoal();
        }

        final colors = _getChipColor(
          g.currentWeight,
          g.goal!.targetWeight,
          g.goal!.goalType,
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
                          "${g.currentWeight}",
                          style: context.textStyles.displayLarge,
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: colors.chipColor,
                            borderRadius: BorderRadius.circular(AppSpacing.md),
                          ),
                          child:
                              weightDelta(
                                    g.currentWeight,
                                    g.goal!.startingWeight,
                                  ) ==
                                  0
                              ? null
                              : Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: AppSpacing.md,
                                    vertical: AppSpacing.sm,
                                  ),
                                  child: Text(
                                    "${(g.currentWeight - g.goal!.startingWeight).toStringAsFixed(2)} kg",
                                    style: context.textStyles.labelSmall!
                                        .copyWith(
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
                        Text("Start: ${g.goal!.startingWeight} kg"),
                        Text("Target: ${g.goal!.targetWeight} kg"),
                      ],
                    ),
                    LinearProgressIndicator(
                      value:
                          (g.goal!.startingWeight - g.currentWeight) /
                          (g.currentWeight - g.goal!.targetWeight),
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
      },
      error: (_, _) {
        return _GoalError(onRetry: () => ref.invalidate(activeGoalProvider));
      },
      loading: () =>
          SliverToBoxAdapter(child: const CircularProgressIndicator()),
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

class _NoActiveGoal extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return _GoalStatusCard(
      icon: FontAwesomeIcons.bullseye,
      iconColor: context.colors.onSecondaryContainer,
      iconBackground: context.colors.secondaryContainer,
      title: 'No active goal',
      description: 'Set a target weight to track your progress.',
      action: AppButton(
        label: 'Add Goal',
        icon: FontAwesomeIcons.plus,
        onPressed: () {},
      ),
    );
  }
}

class _GoalError extends StatelessWidget {
  const new({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return _GoalStatusCard(
      icon: FontAwesomeIcons.circleExclamation,
      iconColor: context.colors.onErrorContainer,
      iconBackground: context.colors.errorContainer,
      title: "Couldn't load your goal",
      description: 'Try again to see your latest progress.',
      action: AppButton(
        label: 'Try Again',
        icon: FontAwesomeIcons.arrowRotateRight,
        variant: AppButtonVariant.ghost,
        onPressed: onRetry,
      ),
    );
  }
}

class _GoalStatusCard extends StatelessWidget {
  const new({
    required this.icon,
    required this.iconColor,
    required this.iconBackground,
    required this.title,
    required this.description,
    required this.action,
  });

  final FaIconData icon;
  final Color iconColor;
  final Color iconBackground;
  final String title;
  final String description;
  final Widget action;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Card(
        margin: const EdgeInsets.fromLTRB(
          AppSpacing.sm,
          AppSpacing.md,
          AppSpacing.sm,
          0,
        ),
        color: context.theme.cardColor,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.lg,
            children: [
              Row(
                spacing: AppSpacing.md,
                children: [
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: iconBackground,
                    child: FaIcon(icon, size: 20, color: iconColor),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: AppSpacing.xs,
                      children: [
                        Text(title, style: context.textStyles.titleMedium),
                        Text(
                          description,
                          style: context.textStyles.bodyMedium?.copyWith(
                            color: context.colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              action,
            ],
          ),
        ),
      ),
    );
  }
}
