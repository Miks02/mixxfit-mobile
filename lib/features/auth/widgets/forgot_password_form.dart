import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/app/router/app_routes.dart';
import 'package:mixxfit/features/auth/factories/auth_factories.dart';
import 'package:mixxfit/features/auth/widgets/auth_heading.dart';
import 'package:mixxfit/features/auth/widgets/auth_switch_prompt.dart';
import 'package:mixxfit/features/auth/widgets/email_field.dart';
import 'package:mixxfit/shared/theme/app_spacing.dart';
import 'package:reactive_forms/reactive_forms.dart';

class ForgotPasswordForm extends StatefulWidget {
  const ForgotPasswordForm({super.key});

  @override
  State<ForgotPasswordForm> createState() => _ForgotPasswordFormState();
}

class _ForgotPasswordFormState extends State<ForgotPasswordForm> {
  final _form = ForgotPasswordFormFactory.create();

  @override
  void dispose() {
    _form.dispose();
    super.dispose();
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
            FilledButton(onPressed: () {}, child: Text("Send Link")),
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
