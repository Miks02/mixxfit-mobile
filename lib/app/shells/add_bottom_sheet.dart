import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/app/router/app_routes.dart';
import 'package:mixxfit/shared/theme/theme.dart';
import 'package:mixxfit/shared/widgets/bottom_sheet_item.dart';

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
            BottomSheetItem(
              icon: FontAwesomeIcons.play,
              accent: app.amber,
              title: "New Workout",
              subtitle: "Begin a new workout",
              onTap: () {}, // TODO: start a workout
            ),
            BottomSheetItem(
              icon: FontAwesomeIcons.clockRotateLeft,
              accent: app.teal,
              title: "Previous Workout",
              subtitle: "Add a previous workout",
              onTap: () {}, // TODO: log a past workout
            ),
            BottomSheetItem(
              icon: FontAwesomeIcons.listCheck,
              accent: app.green,
              title: "New Exercise",
              subtitle: "Create your own exercises",
              onTap: () {}, // TODO: create an exercise
            ),
            BottomSheetItem(
              icon: FontAwesomeIcons.weightScale,
              accent: app.violet,
              title: "New Weight Entry",
              subtitle: "Keep your progress on track",
              onTap: () {
                context.pop(context);
                context.push(AppRoutes.addWeight);
              }, // TODO: log weight
            ),
            BottomSheetItem(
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
