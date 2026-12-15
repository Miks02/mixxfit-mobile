import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mixxfit/app/storage/token_storage.dart';
import 'package:mixxfit/features/auth/data/auth_repository.dart';
import 'package:mixxfit/features/auth/data/models/auth_user.dart';

class AuthNotifier extends AsyncNotifier<AuthUser?> {
  AuthRepository get _repo => ref.read(authRepositoryProvider);

  @override
  FutureOr<AuthUser?> build() async {
    final sub = ref.read(tokenStorageProvider).onCleared.listen((_) {
      state = const AsyncData(null);
    });

    ref.onDispose(sub.cancel);

    if (!await _repo.hasSession()) return null;
    return await _repo.getMe();
  }

  Future<void> login({required String email, required String password}) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final response = await _repo.login(email, password);

      return AuthUser(
        firstName: response.firstName,
        lastName: response.lastName,
        email: response.email,
        roles: response.roles,
      );
    });
  }

  Future<void> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final response = await _repo.register(
        lastName: lastName,
        firstName: firstName,
        email: email,
        password: password,
        confirmPassword: confirmPassword,
      );

      return AuthUser(
        firstName: response.firstName,
        lastName: response.lastName,
        email: response.email,
        roles: response.roles,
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

  Future<void> forgotPassword(String email) async {
    state = const AsyncLoading();
    await AsyncValue.guard(() async {
      await _repo.sendPasswordResetLink(email);
    });
  }
}

final authProvider = AsyncNotifierProvider<AuthNotifier, AuthUser?>(
  AuthNotifier.new,
);
