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

  bool _isLoadingMore = false;

  Future<void> loadMore() async {
    final current = state.asData?.value;

    if (_isLoadingMore || current == null || current.nextCursor == null) {
      return;
    }

    try {
      _isLoadingMore = true;
      final nextPage = await _repository.getPagedWeightEntries(
        current.nextCursor,
      );
      print("CURRENT CURSOR: ${current.nextCursor}");
      print("NEXT CURSOR: ${nextPage.nextCursor}");

      state = AsyncData(
        current.copyWith(
          items: [...current.items, ...nextPage.items],
          nextCursor: nextPage.nextCursor,
        ),
      );
    } finally {
      _isLoadingMore = false;
    }
  }
}

final weightEntriesNotifierProvider =
    AsyncNotifierProvider<WeightEntriesNotifier, CursorPage<WeightEntryItem>>(
      WeightEntriesNotifier.new,
    );
