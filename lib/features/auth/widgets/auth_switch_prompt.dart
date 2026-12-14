import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:mixxfit/shared/theme/theme.dart';

class AuthSwitchPrompt extends StatelessWidget {
  const AuthSwitchPrompt({
    super.key,
    required this.prompt,
    required this.action,
    required this.route,
  });

  final String prompt;
  final String action;
  final String route;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          prompt,
          style: context.textStyles.bodyMedium?.copyWith(
            color: context.colors.onSurfaceVariant,
          ),
        ),
        TextButton(
          onPressed: () {
            FocusScope.of(context).unfocus();
            context.go(route);
          },
          child: Text(action),
        ),
      ],
    );
  }
}
