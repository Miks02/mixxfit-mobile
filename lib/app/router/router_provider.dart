import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mixxfit/app/router/app_routes.dart';
import 'package:mixxfit/app/screens/splash_screen.dart';
import 'package:mixxfit/features/auth/providers/auth_notifier.dart';
import 'package:mixxfit/features/auth/screens/auth_screen.dart';
import 'package:mixxfit/features/auth/widgets/forgot_password_form.dart';
import 'package:mixxfit/features/auth/widgets/login_form.dart';
import 'package:mixxfit/features/auth/widgets/register_form.dart';

const _authPageKey = ValueKey('auth');

Page<void> _authPage(Widget form) => NoTransitionPage(
  key: _authPageKey,
  child: AuthScreen(form: form),
);

const _publicRoutes = {
  AppRoutes.login,
  AppRoutes.register,
  AppRoutes.forgotPassword,
};

final routerProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: AppRoutes.splash,
    redirect: (context, state) {
      final auth = ref.read(authProvider);
      final location = state.matchedLocation;

      if (auth.isLoading && location == AppRoutes.splash) {
        return null;
      }

      final isLoggedIn = auth.value != null;
      final isPublic = _publicRoutes.contains(location);

      if (!isLoggedIn) {
        print("Neulogovan: ${auth.error}");
        return isPublic ? null : AppRoutes.login;
      }

      if (isLoggedIn) {
        print("Ulogovan");
      }

      if (isPublic || location == AppRoutes.splash) {
        return AppRoutes.dashboard;
      }

      return null;
    },
    routes: [
      GoRoute(path: AppRoutes.splash, builder: (_, _) => const SplashScreen()),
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
      GoRoute(
        path: AppRoutes.dashboard,
        builder: (_, _) => const Scaffold(body: Text("Test Dashboard")),
      ),
    ],
  );

  ref.listen(authProvider, (_, _) => router.refresh());
  ref.onDispose(router.dispose);

  return router;
});
