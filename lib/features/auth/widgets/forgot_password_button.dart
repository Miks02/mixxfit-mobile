import 'package:material_ui/material_ui.dart';

import 'package:mixxfit/shared/theme/theme.dart';

class ForgotPasswordButton extends StatelessWidget {
  const ForgotPasswordButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: () => context.showAppSnackBar('Password reset link sent.'),
        child: const Text('Forgot password?'),
      ),
    );
  }
}
