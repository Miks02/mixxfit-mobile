import 'package:freezed_annotation/freezed_annotation.dart';

part 'weight_entry_item.g.dart';
part 'weight_entry_item.freezed.dart';

@freezed
abstract class WeightEntryItem with _$WeightEntryItem {
  const factory WeightEntryItem({
    required String id,
    required double weight,
    required DateTime measuredAt,
    required String? note,
  }) = _WeightEntryItem;

  factory WeightEntryItem.fromJson(Map<String, dynamic> json) =>
      _$WeightEntryItemFromJson(json);
}
