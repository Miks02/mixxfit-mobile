import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/shared/theme/theme.dart';

enum WorkoutType { weightLifting, cardio, bodyWeight }

class WorkoutCard extends StatelessWidget {
  const WorkoutCard({
    super.key,
    required this.title,
    required this.workoutDate,
    required this.exerciseCount,
    required this.length,
    required this.workoutType,
  });

  final WorkoutType workoutType;
  final String title;
  final DateTime workoutDate;
  final int exerciseCount;
  final int length;

  static const _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  String get _formattedDate =>
      '${workoutDate.day} ${_months[workoutDate.month - 1]} ${workoutDate.year}';

  String get _exercisesLabel =>
      '$exerciseCount ${exerciseCount == 1 ? 'exercise' : 'exercises'}';

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textStyles;

    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          spacing: AppSpacing.lg,
          children: [
            _WorkoutIcon(workoutType: workoutType),
            Expanded(
              child: Column(
                spacing: AppSpacing.xs,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.titleSmall,
                  ),
                  Text(
                    '$_formattedDate | $_exercisesLabel',
                    style: textTheme.labelSmall,
                  ),
                ],
              ),
            ),
            Text('$length min', style: textTheme.labelSmall),
          ],
        ),
      ),
    );
  }
}

class _WorkoutIcon extends StatelessWidget {
  const new({required this.workoutType});

  final WorkoutType workoutType;

  @override
  Widget build(BuildContext context) {
    final app = context.appColors;

    final (icon, accent) = switch (workoutType) {
      WorkoutType.weightLifting => (FontAwesomeIcons.dumbbell, app.amber),
      WorkoutType.cardio => (FontAwesomeIcons.personRunning, app.teal),
      WorkoutType.bodyWeight => (FontAwesomeIcons.childReaching, app.violet),
    };

    return Container(
      width: 44,
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: accent.container,
      ),
      child: FaIcon(icon, size: 18, color: accent.color),
    );
  }
}
