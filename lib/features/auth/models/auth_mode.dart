import 'package:mixxfit/app/router/app_routes.dart';

enum AuthMode {
  login(AppRoutes.login),
  register(AppRoutes.register);

  const AuthMode(this.path);

  final String path;

  AuthMode get other => this == login ? register : login;
}
