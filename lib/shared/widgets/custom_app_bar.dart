import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/shared/theme/app_spacing.dart';

class CustomAppBar extends StatelessWidget {
  const new({
    super.key,
    required this.title,
    this.subtitle,
    required this.actions,
  });

  final String title;
  final String? subtitle;
  final List<IconButton> actions;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      toolbarHeight: 72,
      title: Column(
        spacing: AppSpacing.xxs,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.headlineMedium),
          if (subtitle != null)
            Text(
              subtitle!,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).appBarTheme.foregroundColor,
              ),
            ),
        ],
      ),
      actions: actions,
    );
  }
}
