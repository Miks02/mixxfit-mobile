import 'package:dio/dio.dart';
import 'package:mixxfit/app/storage/token_storage.dart';

class AuthInterceptor extends Interceptor {
  AuthInterceptor({required this._tokenStorage});

  final TokenStorage _tokenStorage;

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _tokenStorage.readAccessToken();

    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    return handler.next(options);
  }
}
