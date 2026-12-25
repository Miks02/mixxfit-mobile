import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mixxfit/features/weight-tracking/data/models/goal_item.dart';

part 'last_goal_response.g.dart';
part 'last_goal_response.freezed.dart';

@freezed
abstract class LastGoalResponse with _$LastGoalResponse {
	const factory LastGoalResponse({
		required double currentWeight,
		required GoalItem? goal
	}) = _LastGoalResponse;

	factory LastGoalResponse.fromJson(Map<String, dynamic> json) => _$LastGoalResponseFromJson(json);
}
