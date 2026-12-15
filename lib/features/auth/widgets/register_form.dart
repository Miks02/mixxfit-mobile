import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/app/router/app_routes.dart';
import 'package:mixxfit/features/auth/providers/auth_notifier.dart';
import 'package:reactive_forms/reactive_forms.dart';

import 'package:mixxfit/features/auth/factories/auth_factories.dart';
import 'package:mixxfit/features/auth/widgets/auth_heading.dart';
import 'package:mixxfit/features/auth/widgets/auth_switch_prompt.dart';
import 'package:mixxfit/features/auth/widgets/email_field.dart';
import 'package:mixxfit/features/auth/widgets/legal_text.dart';
import 'package:mixxfit/features/auth/widgets/name_field.dart';
import 'package:mixxfit/features/auth/widgets/password_field.dart';
import 'package:mixxfit/shared/theme/theme.dart';

class RegisterForm extends ConsumerStatefulWidget {
  const RegisterForm({super.key});

  @override
  ConsumerState<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends ConsumerState<RegisterForm> {
  final _form = RegisterFormFactory.create();

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  Future _submit() async {
    if (_form.invalid) {
      _form.markAllAsTouched();
      return;
    }

    final firstName = _form.control(RegisterFormFactory.firstName).value;
    final lastName = _form.control(RegisterFormFactory.lastName).value;
    final email = _form.control('email').value;
    final password = _form.control('password').value;
    final confirmPassword = _form.control('confirmPassword').value;

    await ref
        .read(authProvider.notifier)
        .register(
          firstName: firstName,
          lastName: lastName,
          email: email,
          password: password,
          confirmPassword: confirmPassword,
        );

    if (!mounted) return;

    if (ref.read(authProvider).hasError) {
      context.showAppSnackBar(
        "Registration error",
        type: AppSnackBarType.error,
      );
    } else {
      context.showAppSnackBar("Welcome!", type: AppSnackBarType.success);
    }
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
                    const Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: AppSpacing.lg,
                      children: [
                        Expanded(
                          child: NameField(
                            formControlName: RegisterFormFactory.firstName,
                            hint: 'First name',
                            autofillHint: AutofillHints.givenName,
                            requiredMessage: 'First name is required',
                          ),
                        ),
                        Expanded(
                          child: NameField(
                            formControlName: RegisterFormFactory.lastName,
                            hint: 'Last name',
                            autofillHint: AutofillHints.familyName,
                            requiredMessage: 'Last name is required',
                          ),
                        ),
                      ],
                    ),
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
              route: AppRoutes.login,
            ),
            const LegalText(),
          ],
        ),
      ),
    );
  }
}
