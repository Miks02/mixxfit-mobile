import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/app/models/mobile_platform.dart';
import 'package:mixxfit/app/router/app_routes.dart';
import 'package:mixxfit/features/auth/data/models/login_request.dart';
import 'package:mixxfit/features/auth/providers/auth_notifier.dart';
import 'package:reactive_forms/reactive_forms.dart';

import 'package:mixxfit/features/auth/factories/auth_factories.dart';
import 'package:mixxfit/features/auth/widgets/auth_heading.dart';
import 'package:mixxfit/features/auth/widgets/auth_switch_prompt.dart';
import 'package:mixxfit/features/auth/widgets/email_field.dart';
import 'package:mixxfit/features/auth/widgets/forgot_password_button.dart';
import 'package:mixxfit/features/auth/widgets/password_field.dart';
import 'package:mixxfit/shared/theme/theme.dart';

class LoginForm extends ConsumerStatefulWidget {
  const LoginForm({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _LoginFormState();
}

class _LoginFormState extends ConsumerState<LoginForm> {
  final _form = LoginFormFactory.create();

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
    final model = LoginRequest(
      email: _form.control('email').value as String,
      password: _form.control('password').value as String,
      deviceName: "Honor 400 Pro",
      platform: MobilePlatform.android,
    );

    await ref
        .read(authProvider.notifier)
        .login(email: model.email, password: model.password);

    if (!mounted) return;

    if (ref.read(authProvider).hasError) {
      context.showAppSnackBar("Login has failed", type: AppSnackBarType.error);
    } else {
      context.showAppSnackBar("Welcome!", type: AppSnackBarType.success);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(authProvider).isLoading;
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
                  title: 'Welcome back',
                  subtitle: 'Logr in to continue your progress',
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: AppSpacing.lg,
                  children: [
                    const EmailField(formControlName: LoginFormFactory.email),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        PasswordField(
                          formControlName: LoginFormFactory.password,
                          hint: 'Password',
                          textInputAction: TextInputAction.done,
                          onSubmitted: _submit,
                          validationMessages: {
                            ValidationMessage.required: (_) =>
                                'Password is required',
                          },
                        ),
                        const ForgotPasswordButton(),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            FilledButton(
              onPressed: isLoading ? null : () async => await _submit(),
              child: isLoading
                  ? Row(
                      spacing: AppSpacing.lg,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox.square(
                          dimension: 20,
                          child: CircularProgressIndicator(strokeWidth: 3),
                        ),
                        Text("Logging in..."),
                      ],
                    )
                  : Text("Log In"),
            ),
            AuthSwitchPrompt(
              prompt: "Don't have an account?",
              action: 'Sign up',
              route: AppRoutes.register,
            ),
          ],
        ),
      ),
    );
  }
}
