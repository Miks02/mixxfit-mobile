import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/features/weight-tracking/providers/weight_entries_notifier.dart';
import 'package:mixxfit/features/weight-tracking/widgets/weight_card.dart';
import 'package:mixxfit/shared/theme/theme.dart';
import 'package:mixxfit/shared/widgets/section_header.dart';

class WeightHistory extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() {
    return _WeightHistoryState();
  }
}

class _WeightHistoryState extends ConsumerState<WeightHistory> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  Future<void> _onScroll() async {
    if (_scrollController.position.extentAfter < 200) {
      await ref.read(weightEntriesNotifierProvider.notifier).loadMore();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final entries = ref.watch(weightEntriesNotifierProvider);

    return SliverToBoxAdapter(
      child: Column(
        children: [
          SectionHeader(title: 'Weight History'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
            child: Card(
              color: context.theme.cardColor,
              child: SizedBox(
                height: 430,
                child: entries.when(
                  data: (page) {
                    return page.items.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              spacing: AppSpacing.md,
                              children: [
                                FaIcon(FontAwesomeIcons.xmark),
                                Text(
                                  "You don't have any entries",
                                  style: context.textStyles.titleMedium,
                                ),
                              ],
                            ),
                          )
                        : ListView.builder(
                            controller: _scrollController,
                            itemCount: page.items.length,
                            padding: EdgeInsets.zero,
                            itemBuilder: (_, index) {
                              final entry = page.items[index];
                              return WeightCard(
                                date: entry.measuredAt,
                                weight: entry.weight,
                                previousWeight: index + 1 < page.items.length
                                    ? page.items[index + 1].weight
                                    : null,
                              );
                            },
                          );
                  },
                  error: (_, _) => Text("Error occurred"),
                  loading: () => const CircularProgressIndicator(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
