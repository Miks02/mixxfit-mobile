import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/app/router/app_routes.dart';

import 'package:mixxfit/shared/theme/theme.dart';

class ForgotPasswordButton extends StatelessWidget {
  const ForgotPasswordButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: () => context.go(AppRoutes.forgotPassword),
        child: const Text('Forgot password?'),
      ),
    );
  }
}
