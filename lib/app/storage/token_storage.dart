import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenStorage {
  TokenStorage({required this._storage});

  final FlutterSecureStorage _storage;
  final _clearedController = StreamController<void>.broadcast();

  static const _accessTokenKey = 'access_token';
  static const _refreshTokenKey = 'refresh_token';
  static const _refreshExpiresKey = 'refresh_token_expires_at';

  String? _accessToken;
  String? _refreshToken;
  DateTime? _refreshExpiresAt;

  Stream<void> get onCleared => _clearedController.stream;
  Future<void>? _loading;

  Future<void> _ensureLoaded() => _loading ??= _load();

  Future<void> _load() async {
    _accessToken = await _storage.read(key: _accessTokenKey);
    _refreshToken = await _storage.read(key: _refreshTokenKey);
    final raw = await _storage.read(key: _refreshExpiresKey);
    _refreshExpiresAt = raw == null ? null : DateTime.parse(raw);
  }

  Future<String?> readAccessToken() async {
    await _ensureLoaded();
    return _accessToken;
  }

  Future<String?> readRefreshToken() async {
    await _ensureLoaded();
    return _refreshToken;
  }

  Future<bool> hasValidSession() async {
    await _ensureLoaded();
    final expiresAt = _refreshExpiresAt;
    return _refreshToken != null &&
        expiresAt != null &&
        expiresAt.isAfter(DateTime.now());
  }

  Future<void> save({
    required String accessToken,
    required String refreshToken,
    required DateTime refreshTokenExpiresAt,
  }) async {
    await _ensureLoaded();
    _accessToken = accessToken;
    _refreshToken = refreshToken;
    _refreshExpiresAt = refreshTokenExpiresAt;

    await _storage.write(key: _accessTokenKey, value: accessToken);
    await _storage.write(key: _refreshTokenKey, value: refreshToken);
    await _storage.write(
      key: _refreshExpiresKey,
      value: refreshTokenExpiresAt.toIso8601String(),
    );
  }

  Future<void> clear() async {
    await _ensureLoaded();
    _accessToken = null;
    _refreshToken = null;
    _refreshExpiresAt = null;
    await _storage.deleteAll();
    _clearedController.add(null);
  }
}

final tokenStorageProvider = Provider<TokenStorage>(
  (ref) => TokenStorage(storage: const FlutterSecureStorage()),
);
