import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/shared/theme/app_spacing.dart';

class SectionHeader extends StatelessWidget {
  const new({super.key, required this.title, this.subHeader});

  final String title;
  final Widget? subHeader;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.sm,
        AppSpacing.xxxl,
        AppSpacing.sm,
        AppSpacing.sm,
      ),
      child: Row(
        children: [
          Expanded(child: Text(title, style: textTheme.headlineSmall)),
          ?subHeader,
        ],
      ),
    );
  }
}
