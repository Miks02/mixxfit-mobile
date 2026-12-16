import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/features/dashboard/widgets/workout_card.dart';
import 'package:mixxfit/shared/theme/app_spacing.dart';
import 'package:mixxfit/shared/widgets/section_header.dart';

typedef _MockWorkout = ({
  String title,
  DateTime date,
  int exerciseCount,
  int length,
  WorkoutType type,
});

// Mock data until workouts come from the backend.
final _recentWorkouts = <_MockWorkout>[
  (
    title: 'Upper Body',
    date: DateTime(2026, 12, 15),
    exerciseCount: 7,
    length: 64,
    type: WorkoutType.weightLifting,
  ),
  (
    title: 'Morning Run',
    date: DateTime(2026, 12, 14),
    exerciseCount: 1,
    length: 35,
    type: WorkoutType.cardio,
  ),
  (
    title: 'Leg Day',
    date: DateTime(2026, 12, 12),
    exerciseCount: 6,
    length: 72,
    type: WorkoutType.weightLifting,
  ),
  (
    title: 'Calisthenics',
    date: DateTime(2026, 12, 11),
    exerciseCount: 5,
    length: 45,
    type: WorkoutType.bodyWeight,
  ),
  (
    title: 'Push Day',
    date: DateTime(2026, 12, 9),
    exerciseCount: 8,
    length: 68,
    type: WorkoutType.weightLifting,
  ),
  (
    title: 'Cycling',
    date: DateTime(2026, 12, 8),
    exerciseCount: 1,
    length: 50,
    type: WorkoutType.cardio,
  ),
];

class RecentWorkouts extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Column(
        children: [
          SectionHeader(
            title: "Recent Workouts",
            subHeader: TextButton(onPressed: () {}, child: Text("See All")),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: 0,
            ),
            child: Card(
              color: Theme.of(context).cardColor,

              child: SizedBox(
                height: 300,
                child: ListView.builder(
                  itemCount: _recentWorkouts.length,
                  padding: EdgeInsets.all(AppSpacing.xs),
                  itemBuilder: (_, index) {
                    final workout = _recentWorkouts[index];
                    return WorkoutCard(
                      title: workout.title,
                      workoutDate: workout.date,
                      exerciseCount: workout.exerciseCount,
                      length: workout.length,
                      workoutType: workout.type,
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
