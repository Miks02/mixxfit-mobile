import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mixxfit/features/auth/data/auth_repository.dart';

class ForgotPasswordNotifier extends AsyncNotifier<bool> {
  @override
  FutureOr<bool> build() => false;

  Future<void> forgotPassword(String email) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(authRepositoryProvider).sendPasswordResetLink(email);
      return true;
    });
  }
}

final forgotPasswordProvider =
    AsyncNotifierProvider.autoDispose<ForgotPasswordNotifier, bool>(
      ForgotPasswordNotifier.new,
    );
