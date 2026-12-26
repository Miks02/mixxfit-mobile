import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mixxfit/app/pagination/cursor_page.dart';
import 'package:mixxfit/features/weight-tracking/data/models/log_weight_request.dart';
import 'package:mixxfit/features/weight-tracking/data/models/weight_entry_item.dart';
import 'package:mixxfit/features/weight-tracking/data/weight_tracking_repository.dart';
import 'package:uuid/uuid.dart';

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

  Future<void> logWeight(
    double weight,
    DateTime measuredAt,
    String? note,
  ) async {
    final requestModel = LogWeightRequest(
      id: const Uuid().v7(),
      weight: weight,
      measuredAt: measuredAt,
      note: note,
    );

    final response = await _repository.logWeight(requestModel);

    final newEntry = WeightEntryItem(
      id: response.id,
      weight: response.weight,
      measuredAt: response.measuredAt.toUtc(),
      note: response.note,
    );

    final current = state.asData?.value;

    if (current == null) {
      ref.invalidateSelf();
      return;
    }

    final items = [newEntry, ...current.items];

    if (newEntry.measuredAt.isAfter(items.last.measuredAt)) return;

    items.sort((a, b) => b.measuredAt.compareTo(a.measuredAt));

    state = AsyncData(current.copyWith(items: items));
  }
}

final weightEntriesNotifierProvider =
    AsyncNotifierProvider<WeightEntriesNotifier, CursorPage<WeightEntryItem>>(
      WeightEntriesNotifier.new,
    );
