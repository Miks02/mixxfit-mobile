import 'package:material_ui/material_ui.dart';
import 'package:reactive_forms/reactive_forms.dart';

import 'package:mixxfit/features/auth/factories/auth_factories.dart';
import 'package:mixxfit/features/auth/widgets/auth_heading.dart';
import 'package:mixxfit/features/auth/widgets/auth_switch_prompt.dart';
import 'package:mixxfit/features/auth/widgets/email_field.dart';
import 'package:mixxfit/features/auth/widgets/legal_text.dart';
import 'package:mixxfit/features/auth/widgets/password_field.dart';
import 'package:mixxfit/shared/theme/theme.dart';

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key, required this.onSwitch});

  final VoidCallback onSwitch;

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  final _form = RegisterFormFactory.create();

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
    context.showAppSnackBar('Account created.', type: AppSnackBarType.success);
  }

  @override
  Widget build(BuildContext context) {
    return ReactiveForm(
      formGroup: _form,
      child: AutofillGroup(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.md,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.xxl,
              children: [
                const AuthHeading(
                  title: 'Create account',
                  subtitle: 'Start tracking your workouts and progress',
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: AppSpacing.lg,
                  children: [
                    const EmailField(
                      formControlName: RegisterFormFactory.email,
                    ),
                    PasswordField(
                      formControlName: RegisterFormFactory.password,
                      hint: 'Password',
                      helperText:
                          'At least ${RegisterFormFactory.passwordMinLength} characters',
                      autofillHints: const [AutofillHints.newPassword],
                      validationMessages: {
                        ValidationMessage.required: (_) =>
                            'Password is required',
                        ValidationMessage.minLength: (_) =>
                            'Use at least ${RegisterFormFactory.passwordMinLength} '
                            'characters',
                      },
                    ),
                    PasswordField(
                      formControlName: RegisterFormFactory.confirmPassword,
                      hint: 'Confirm Password',
                      textInputAction: TextInputAction.done,
                      autofillHints: const [AutofillHints.newPassword],
                      onSubmitted: _submit,
                      validationMessages: {
                        ValidationMessage.required: (_) =>
                            'Confirm your password',
                        ValidationMessage.mustMatch: (_) =>
                            'Passwords do not match',
                      },
                    ),
                  ],
                ),
                FilledButton(
                  onPressed: _submit,
                  child: const Text('Create account'),
                ),
              ],
            ),
            AuthSwitchPrompt(
              prompt: 'Already have an account?',
              action: 'Log in',
              onTap: widget.onSwitch,
            ),
            const LegalText(),
          ],
        ),
      ),
    );
  }
}
