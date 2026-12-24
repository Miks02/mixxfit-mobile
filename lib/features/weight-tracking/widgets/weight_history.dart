import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/features/weight-tracking/providers/weight_entries_notifier.dart';
import 'package:mixxfit/features/weight-tracking/widgets/weight_card.dart';
import 'package:mixxfit/shared/theme/theme.dart';
import 'package:mixxfit/shared/widgets/section_header.dart';

typedef WeightEntry = ({DateTime date, double weight});

class WeightHistory extends ConsumerWidget {
  const new({super.key});

  // static final entries = <WeightEntry>[
  //   (date: DateTime(2026, 12, 21), weight: 92.0),
  //   (date: DateTime(2026, 12, 18), weight: 92.4),
  //   (date: DateTime(2026, 12, 15), weight: 92.2),
  //   (date: DateTime(2026, 12, 12), weight: 93.1),
  //   (date: DateTime(2026, 12, 9), weight: 93.8),
  //   (date: DateTime(2026, 12, 6), weight: 95.0),
  // ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
