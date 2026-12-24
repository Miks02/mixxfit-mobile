import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mixxfit/app/pagination/cursor_page.dart';
import 'package:mixxfit/features/weight-tracking/data/models/goal_item.dart';
import 'package:mixxfit/features/weight-tracking/data/models/weight_entry_item.dart';

part 'weight_summary_response.g.dart';
part 'weight_summary_response.freezed.dart';

@freezed
abstract class WeightSummaryResponse with _$WeightSummaryResponse {
  const factory WeightSummaryResponse({
    required CursorPage<WeightEntryItem> pagedWeightEntries,
    required GoalItem? activeGoal,
  }) = _WeightSummaryResponse;

  factory WeightSummaryResponse.fromJson(Map<String, dynamic> json) =>
      _$WeightSummaryResponseFromJson(json);
}
