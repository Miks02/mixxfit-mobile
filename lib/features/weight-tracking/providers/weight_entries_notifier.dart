import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mixxfit/app/pagination/cursor_page.dart';
import 'package:mixxfit/features/weight-tracking/data/models/weight_entry_item.dart';
import 'package:mixxfit/features/weight-tracking/data/weight_tracking_repository.dart';

class WeightEntriesNotifier extends AsyncNotifier<CursorPage<WeightEntryItem>> {
  WeightTrackingRepository get _repository =>
      ref.read(weightTrackingRepositoryProvider);

  @override
  Future<CursorPage<WeightEntryItem>> build() =>
      _repository.getPagedWeightEntries(null);
}

final weightEntriesNotifierProvider =
    AsyncNotifierProvider<WeightEntriesNotifier, CursorPage<WeightEntryItem>>(
      WeightEntriesNotifier.new,
    );
