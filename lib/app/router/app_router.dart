import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:mixxfit/app/router/app_routes.dart';
import 'package:mixxfit/features/auth/models/auth_mode.dart';
import 'package:mixxfit/features/auth/screens/auth_screen.dart';

const _authPageKey = ValueKey('auth');

Page<void> _authPage(AuthMode mode) => NoTransitionPage(
  key: _authPageKey,
  child: AuthScreen(mode: mode),
);

final appRouter = GoRouter(
  initialLocation: AppRoutes.login,
  routes: [
    GoRoute(
      path: AppRoutes.login,
      pageBuilder: (_, _) => _authPage(AuthMode.login),
    ),
    GoRoute(
      path: AppRoutes.register,
      pageBuilder: (_, _) => _authPage(AuthMode.register),
    ),
    GoRoute(
      path: AppRoutes.forgotPassword,
      pageBuilder: (_, _) => _authPage(AuthMode.forgotPassword),
    ),
  ],
);
