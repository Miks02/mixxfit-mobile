import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/shared/theme/theme.dart';
import 'package:mixxfit/shared/widgets/section_header.dart';

class QuickActions extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Column(
        children: [
          SectionHeader(title: "Quick Actions"),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _QuickActionButton(
                  actionTitle: "Add Workout",
                  iconData: FontAwesomeIcons.dumbbell,
                  onTap: () {}, // TODO: hook up action
                ),
                _QuickActionButton(
                  actionTitle: "Log Weight",
                  iconData: FontAwesomeIcons.weightScale,
                  onTap: () {}, // TODO: hook up action
                ),
                _QuickActionButton(
                  actionTitle: "Calories",
                  iconData: FontAwesomeIcons.calculator,
                  onTap: () {}, // TODO: hook up action
                ),
                _QuickActionButton(
                  actionTitle: "Settings",
                  iconData: FontAwesomeIcons.gear,
                  onTap: () {}, // TODO: hook up action
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  const new({
    required this.actionTitle,
    required this.iconData,
    required this.onTap,
  });

  final String actionTitle;
  final FaIconData iconData;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        spacing: AppSpacing.sm,
        children: [
          Material(
            color: context.colors.primary,
            shape: const CircleBorder(),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onTap,
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: FaIcon(iconData, color: context.colors.onPrimary),
              ),
            ),
          ),
          Text(
            actionTitle,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.labelMedium,
          ),
        ],
      ),
    );
  }
}
