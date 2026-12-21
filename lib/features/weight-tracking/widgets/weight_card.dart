import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/features/weight-tracking/widgets/weight_bottom_sheet.dart';
import 'package:mixxfit/shared/theme/theme.dart';

class WeightCard extends StatelessWidget {
  const new({
    super.key,
    required this.date,
    required this.weight,
    this.previousWeight,
  });

  final DateTime date;
  final double weight;
  final double? previousWeight;

  String get _changeLabel {
    final previous = previousWeight;
    if (previous == null) return 'Initial';
    final change = weight - previous;
    return '${change > 0 ? '+' : ''}${change.toStringAsFixed(1)} kg';
  }

  @override
  Widget build(BuildContext context) {
    final text = context.textStyles;
    final accent = context.appColors.teal;

    return InkWell(
      onTap: () {
        WeightBottomSheet.show(context, date: date, weight: weight);
      },
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          spacing: AppSpacing.lg,
          children: [
            Container(
              width: 44,
              height: 44,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: accent.container,
              ),
              child: FaIcon(
                FontAwesomeIcons.weightScale,
                size: 18,
                color: accent.color,
              ),
            ),
            Expanded(
              child: Column(
                spacing: AppSpacing.xs,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${weight.toStringAsFixed(1)} kg',
                    style: text.titleSmall,
                  ),
                  Text(
                    MaterialLocalizations.of(context).formatShortDate(date),
                    style: text.labelSmall,
                  ),
                ],
              ),
            ),
            Text(_changeLabel, style: text.labelSmall),
          ],
        ),
      ),
    );
  }
}
