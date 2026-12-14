import 'package:mixxfit/app/router/app_routes.dart';

enum AuthMode {
  login(AppRoutes.login),
  register(AppRoutes.register),
  forgotPassword(AppRoutes.forgotPassword);

  const AuthMode(this.path);

  final String path;

  AuthMode get other {
    if (this == AuthMode.login) return register;
    if (this == AuthMode.register) return login;

    return login;
  }
}
