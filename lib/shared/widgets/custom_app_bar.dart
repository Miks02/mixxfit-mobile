import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/shared/theme/theme.dart';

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
          Text(title, style: context.textStyles.headlineMedium),
          if (subtitle != null)
            Text(
              subtitle!,
              style: context.textStyles.bodyMedium?.copyWith(
                color: context.appBarTheme.foregroundColor,
              ),
            ),
        ],
      ),
      actions: actions,
    );
  }
}
