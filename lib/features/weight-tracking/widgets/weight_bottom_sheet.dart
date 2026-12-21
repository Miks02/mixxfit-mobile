import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/shared/theme/theme.dart';
import 'package:mixxfit/shared/widgets/bottom_sheet_item.dart';

class WeightBottomSheet extends StatelessWidget {
  const new({super.key, required this.date, required this.weight});

  final DateTime date;
  final double weight;

  static Future<void> show(
    BuildContext context, {
    required DateTime date,
    required double weight,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      builder: (_) => WeightBottomSheet(date: date, weight: weight),
    );
  }

  @override
  Widget build(BuildContext context) {
    final app = context.appColors;
    return SafeArea(
      child: SingleChildScrollView(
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
            Text(
              '${weight.toStringAsFixed(1)} kg',
              style: context.textStyles.headlineSmall,
            ),
            Text(
              MaterialLocalizations.of(context).formatShortDate(date),
              style: context.textStyles.labelSmall,
            ),
            BottomSheetItem(
              icon: FontAwesomeIcons.bullseye,
              accent: app.amber,
              title: 'Set as goal start',
              subtitle: 'Track progress from this weight',
              onTap: () {},
            ),
            BottomSheetItem(
              icon: FontAwesomeIcons.pen,
              accent: app.teal,
              title: 'Edit',
              subtitle: 'Update the recorded weight',
              onTap: () {},
            ),
            BottomSheetItem(
              icon: FontAwesomeIcons.trash,
              accent: app.red,
              title: 'Remove',
              subtitle: 'Delete this entry from your history',
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
