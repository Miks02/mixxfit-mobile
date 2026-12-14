import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mixxfit/features/auth/data/auth_repository.dart';
import 'package:mixxfit/features/auth/data/models/auth_response.dart';

class AuthNotifier extends AsyncNotifier<AuthResponse?> {
  AuthRepository get _repo => ref.read(authRepositoryProvider);

  @override
  FutureOr<AuthResponse?> build() async {
    if (!await _repo.hasSession()) return null;
    return _repo.getMe();
  }

  Future<void> login({required String email, required String password}) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      return await _repo.login(email, password);
    });
  }

  Future<void> register({
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      return await _repo.register(
        email: email,
        password: password,
        confirmPassword: confirmPassword,
      );
    });
  }

  Future<void> getMe() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      return await _repo.getMe();
    });
  }

  Future<void> logout() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await _repo.logout();
      return null;
    });
  }
}

final authProvider = AsyncNotifierProvider<AuthNotifier, AuthResponse?>(
  AuthNotifier.new,
);
