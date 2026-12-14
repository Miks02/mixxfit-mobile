import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:mixxfit/features/auth/models/auth_mode.dart';
import 'package:mixxfit/features/auth/widgets/auth_motion.dart';
import 'package:mixxfit/features/auth/widgets/forgot_password_form.dart';
import 'package:mixxfit/features/auth/widgets/login_form.dart';
import 'package:mixxfit/features/auth/widgets/register_form.dart';

class AuthFormSwitcher extends StatelessWidget {
  const AuthFormSwitcher({super.key, required this.mode});

  final AuthMode mode;

  void _switchMode(BuildContext context) {
    FocusScope.of(context).unfocus();
    context.go(mode.other.path);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: AuthMotion.formSwitchDuration,
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeIn,
      layoutBuilder: (current, previous) => Stack(
        alignment: Alignment.topCenter,
        children: [...previous, ?current],
      ),
      child: switch (mode) {
        AuthMode.login => LoginForm(
          key: const ValueKey(AuthMode.login),
          onSwitch: () => _switchMode(context),
        ),
        AuthMode.register => RegisterForm(
          key: const ValueKey(AuthMode.register),
          onSwitch: () => _switchMode(context),
        ),
        AuthMode.forgotPassword => ForgotPasswordForm(
          key: const ValueKey(AuthMode.forgotPassword),
          onSwitch: () => _switchMode(context),
        ),
      },
    );
  }
}
