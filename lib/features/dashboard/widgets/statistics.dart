import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/features/dashboard/widgets/stat_card.dart';
import 'package:mixxfit/shared/widgets/section_header.dart';


class Statistics extends StatelessWidget {
  const new({super.key, required this.cards});

  final List<StatCard> cards;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(title: "Statistics"),
          SizedBox(
            height: 140,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              separatorBuilder: (_, _) => SizedBox(width: 0),
              itemCount: cards.length,
              itemBuilder: (_, i) => cards[i],
            ),
          ),
        ],
      ),
    );
  }
}
