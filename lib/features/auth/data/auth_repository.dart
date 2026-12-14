import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mixxfit/app/network/dio_provider.dart';
import 'package:mixxfit/app/services/device_info_service.dart';
import 'package:mixxfit/app/storage/token_storage.dart';
import 'package:mixxfit/features/auth/data/models/auth_response.dart';
import 'package:mixxfit/features/auth/data/models/auth_user.dart';
import 'package:mixxfit/features/auth/data/models/login_request.dart';
import 'package:mixxfit/features/auth/data/models/register_request.dart';
import 'package:mixxfit/features/auth/data/models/tokens_response.dart';

class AuthRepository {
  AuthRepository({
    required this._dio,
    required this._deviceInfoService,
    required this._tokenStorage,
  });

  final TokenStorage _tokenStorage;
  final Dio _dio;
  final DeviceInfoService _deviceInfoService;

  Future<bool> hasSession() async => await _tokenStorage.hasValidSession();

  Future<AuthUser> getMe() async {
    final response = await _dio.get<Map<String, dynamic>>("/auth/me");

    final data = AuthUser.fromJson(response.data!);
    return data;
  }

  Future<AuthResponse> login(String email, String password) async {
    final deviceInfo = await _deviceInfoService.get();

    final request = LoginRequest(
      email: email,
      password: password,
      deviceName: deviceInfo.name,
      platform: deviceInfo.platform,
    ).toJson();

    final response = await _dio.post<Map<String, dynamic>>(
      "/auth/mobile/login",
      data: request,
    );

    final data = AuthResponse.fromJson(response.data!);

    await _tokenStorage.save(
      accessToken: data.accessToken,
      refreshToken: data.refreshToken,
      refreshTokenExpiresAt: data.refreshTokenExpiresAt,
    );

    return data;
  }

  Future<AuthResponse> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    final deviceInfo = await _deviceInfoService.get();

    final request = RegisterRequest(
      firstName: firstName,
      lastName: lastName,
      email: email,
      password: password,
      confirmPassword: confirmPassword,
      deviceName: deviceInfo.name,
      platform: deviceInfo.platform,
    ).toJson();

    final response = await _dio.post<Map<String, dynamic>>(
      "/auth/mobile/register",
      data: request,
    );

    final data = AuthResponse.fromJson(response.data!);

    await _tokenStorage.save(
      accessToken: data.accessToken,
      refreshToken: data.refreshToken,
      refreshTokenExpiresAt: data.refreshTokenExpiresAt,
    );

    return data;
  }

  Future<void> logout() async {
    await _dio.post("/auth/logout");
    await _tokenStorage.clear();
  }

  Future<void> rotateTokens() async {
    final tokens = await _dio.post<Map<String, dynamic>>("/auth/rotate-tokens");

    final data = TokensResponse.fromJson(tokens.data!);

    await _tokenStorage.clear();
    await _tokenStorage.save(
      accessToken: data.accessToken,
      refreshToken: data.refreshToken,
      refreshTokenExpiresAt: data.refreshTokenExpiresAt,
    );
  }
}

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepository(
    dio: ref.watch(dioProvider),
    deviceInfoService: ref.watch(deviceInfoServiceProvider),
    tokenStorage: ref.watch(tokenStorageProvider),
  ),
);
