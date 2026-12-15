import 'package:reactive_forms/reactive_forms.dart';

abstract final class LoginFormFactory {
  static const email = 'email';
  static const password = 'password';

  static FormGroup create() => FormGroup({
    email: FormControl<String>(
      validators: [Validators.required, Validators.email],
    ),
    password: FormControl<String>(validators: [Validators.required]),
  });
}

abstract final class RegisterFormFactory {
  static const firstName = 'firstName';
  static const lastName = 'lastName';
  static const email = 'email';
  static const password = 'password';
  static const confirmPassword = 'confirmPassword';

  static const passwordMinLength = 8;

  static FormGroup create() => FormGroup(
    {
      firstName: FormControl<String>(validators: [Validators.required]),
      lastName: FormControl<String>(validators: [Validators.required]),
      email: FormControl<String>(
        validators: [Validators.required, Validators.email],
      ),
      password: FormControl<String>(
        validators: [
          Validators.required,
          Validators.minLength(passwordMinLength),
        ],
      ),
      confirmPassword: FormControl<String>(validators: [Validators.required]),
    },
    validators: [Validators.mustMatch(password, confirmPassword)],
  );
}

abstract final class ForgotPasswordFormFactory {
  static const email = 'email';

  static FormGroup create() => FormGroup({
    email: FormControl<String>(
      validators: [Validators.required, Validators.email],
    ),
  });
}
