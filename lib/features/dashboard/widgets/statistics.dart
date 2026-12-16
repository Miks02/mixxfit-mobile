import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/features/dashboard/widgets/stat_card.dart';
import 'package:mixxfit/shared/theme/theme.dart';
import 'package:mixxfit/shared/widgets/section_header.dart';

class StatItem {
  StatItem({
    required this.title,
    required this.value,
    required this.accent,
    required this.iconData,
  });

  final String title;
  final String value;
  final AccentColor accent;
  final FaIconData iconData;
}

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

