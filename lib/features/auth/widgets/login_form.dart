import 'package:material_ui/material_ui.dart';
import 'package:reactive_forms/reactive_forms.dart';

import 'package:mixxfit/features/auth/factories/auth_factories.dart';
import 'package:mixxfit/features/auth/widgets/auth_heading.dart';
import 'package:mixxfit/features/auth/widgets/auth_switch_prompt.dart';
import 'package:mixxfit/features/auth/widgets/email_field.dart';
import 'package:mixxfit/features/auth/widgets/forgot_password_button.dart';
import 'package:mixxfit/features/auth/widgets/password_field.dart';
import 'package:mixxfit/shared/theme/theme.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key, required this.onSwitch});

  final VoidCallback onSwitch;

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _form = LoginFormFactory.create();

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  void _submit() {
    if (_form.invalid) {
      _form.markAllAsTouched();
      return;
    }
    context.showAppSnackBar('Logged in.', type: AppSnackBarType.success);
  }

  @override
  Widget build(BuildContext context) {
    return ReactiveForm(
      formGroup: _form,
      child: AutofillGroup(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const AuthHeading(
              title: 'Welcome back',
              subtitle: 'Log in to continue your progress',
            ),
            const SizedBox(height: AppSpacing.xxl),
            const EmailField(formControlName: LoginFormFactory.email),
            const SizedBox(height: AppSpacing.lg),
            PasswordField(
              formControlName: LoginFormFactory.password,
              hint: 'Password',
              textInputAction: TextInputAction.done,
              onSubmitted: _submit,
              validationMessages: {
                ValidationMessage.required: (_) => 'Password is required',
              },
            ),
            const ForgotPasswordButton(),
            const SizedBox(height: AppSpacing.xs),
            FilledButton(onPressed: _submit, child: const Text('Log in')),
            const SizedBox(height: AppSpacing.md),
            AuthSwitchPrompt(
              prompt: "Don't have an account?",
              action: 'Sign up',
              onTap: widget.onSwitch,
            ),
          ],
        ),
      ),
    );
  }
}
