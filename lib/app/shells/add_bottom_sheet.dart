import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/shared/theme/theme.dart';

/// The "Add" sheet opened by the shell's plus button.
class AddBottomSheet extends StatelessWidget {
  const new({super.key});

  /// Opens the sheet: `AddBottomSheet.show(context)`.
  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      builder: (_) => const AddBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final app = context.appColors;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          0,
          AppSpacing.md,
          AppSpacing.xl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: AppSpacing.sm,
          children: [
            Text("Add", style: context.textStyles.headlineSmall),
            _SheetItem(
              icon: FontAwesomeIcons.play,
              accent: app.amber,
              title: "New Workout",
              subtitle: "Begin a new workout",
              onTap: () {}, // TODO: start a workout
            ),
            _SheetItem(
              icon: FontAwesomeIcons.clockRotateLeft,
              accent: app.teal,
              title: "Previous Workout",
              subtitle: "Add a previous workout",
              onTap: () {}, // TODO: log a past workout
            ),
            _SheetItem(
              icon: FontAwesomeIcons.listCheck,
              accent: app.green,
              title: "New Exercise",
              subtitle: "Create your own exercises",
              onTap: () {}, // TODO: create an exercise
            ),
            _SheetItem(
              icon: FontAwesomeIcons.weightScale,
              accent: app.violet,
              title: "New Weight Entry",
              subtitle: "Keep your progress on track",
              onTap: () {}, // TODO: log weight
            ),
            _SheetItem(
              icon: FontAwesomeIcons.bullseye,
              accent: app.red,
              title: "New Weight Goal",
              subtitle: "Set a new goal for yourself to reach",
              onTap: () {}, // TODO: create an exercise
            ),
          ],
        ),
      ),
    );
  }
}

class _SheetItem extends StatelessWidget {
  const new({
    required this.icon,
    required this.accent,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final FaIconData icon;
  final AccentColor accent;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textStyles;

    return Material(
      color: context.bottomSheetTheme.backgroundColor,
      clipBehavior: Clip.antiAlias,
      borderRadius: BorderRadius.circular(AppSpacing.md),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.sm),
          child: Row(
            spacing: AppSpacing.md,
            children: [
              Container(
                // Fixed size so every circle matches, whatever the icon's width.
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: accent.container,
                ),
                child: FaIcon(icon, size: 16, color: accent.color),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: textTheme.titleSmall),
                    Text(subtitle, style: textTheme.labelSmall),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
