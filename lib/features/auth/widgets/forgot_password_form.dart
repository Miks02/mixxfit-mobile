import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/app/router/app_routes.dart';
import 'package:mixxfit/features/auth/factories/auth_factories.dart';
import 'package:mixxfit/features/auth/providers/auth_notifier.dart';
import 'package:mixxfit/features/auth/widgets/auth_heading.dart';
import 'package:mixxfit/features/auth/widgets/auth_switch_prompt.dart';
import 'package:mixxfit/features/auth/widgets/email_field.dart';
import 'package:mixxfit/shared/theme/app_snack_bar.dart';
import 'package:mixxfit/shared/theme/app_spacing.dart';
import 'package:reactive_forms/reactive_forms.dart';

class ForgotPasswordForm extends ConsumerStatefulWidget {
  const ForgotPasswordForm({super.key});

  @override
  ConsumerState<ForgotPasswordForm> createState() => _ForgotPasswordFormState();
}

class _ForgotPasswordFormState extends ConsumerState<ForgotPasswordForm> {
  final _form = ForgotPasswordFormFactory.create();

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_form.invalid) {
      _form.markAllAsTouched();
      return;
    }

    final email = _form.control(ForgotPasswordFormFactory.email).value;

    await ref.read(authProvider.notifier).forgotPassword(email);

    if (!mounted) return;

    if (ref.read(authProvider).hasError) {
      context.showAppSnackBar(
        "An error has occured",
        type: AppSnackBarType.error,
      );
      return;
    }

    context.showAppSnackBar("Email sent!", type: AppSnackBarType.success);
  }

  @override
  Widget build(BuildContext context) {
    return ReactiveForm(
      formGroup: _form,
      child: AutofillGroup(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.lg,
          children: [
            const AuthHeading(
              title: "Forgot Password",
              subtitle: "Recieve an email for resseting your password",
            ),
            EmailField(formControlName: ForgotPasswordFormFactory.email),
            FilledButton(onPressed: _submit, child: Text("Send Link")),
            AuthSwitchPrompt(
              prompt: 'Not registered yet?',
              action: 'Sign up',
              route: AppRoutes.register,
            ),
          ],
        ),
      ),
    );
  }
}
