import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mixxfit/features/weight-tracking/data/models/goal_status.dart';
import 'package:mixxfit/features/weight-tracking/data/models/goal_type.dart';

part 'goal_item.freezed.dart';
part 'goal_item.g.dart';

@freezed
abstract class GoalItem with _$GoalItem {
  const factory GoalItem({
    required String id,
    required double startingWeight,
    required double targetWeight,
    required DateTime goalSetAt,
    required GoalStatus goalStatus,
    required GoalType goalType,
  }) = _GoalItem;

  factory GoalItem.fromJson(Map<String, dynamic> json) =>
      _$GoalItemFromJson(json);
}
