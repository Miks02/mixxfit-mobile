import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:mixxfit/app/router/app_routes.dart';
import 'package:mixxfit/features/auth/screens/auth_screen.dart';
import 'package:mixxfit/features/auth/widgets/forgot_password_form.dart';
import 'package:mixxfit/features/auth/widgets/login_form.dart';
import 'package:mixxfit/features/auth/widgets/register_form.dart';

const _authPageKey = ValueKey('auth');

Page<void> _authPage(Widget form) => NoTransitionPage(
  key: _authPageKey,
  child: AuthScreen(form: form),
);

final appRouter = GoRouter(
  initialLocation: AppRoutes.login,
  routes: [
    GoRoute(
      path: AppRoutes.login,
      pageBuilder: (_, _) => _authPage(const LoginForm()),
    ),
    GoRoute(
      path: AppRoutes.register,
      pageBuilder: (_, _) => _authPage(const RegisterForm()),
    ),
    GoRoute(
      path: AppRoutes.forgotPassword,
      pageBuilder: (_, _) => _authPage(const ForgotPasswordForm()),
    ),
  ],
);
