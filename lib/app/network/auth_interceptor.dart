import 'package:dio/dio.dart';
import 'package:mixxfit/app/storage/token_storage.dart';

class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor({required this._tokenStorage, required this._plainDio});

  final TokenStorage _tokenStorage;
  final Dio _plainDio;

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

  @override
    Future<void> onError(
      DioException err,
      ErrorInterceptorHandler handler,
    ) async {
      if (err.response?.statusCode != 401) {
        return handler.next(err);
      }
  
      final currentToken = await _tokenStorage.readAccessToken();
      if (currentToken == null) {
        return handler.next(err);  
      }
  
      try {
        if (_tokenFrom(err.requestOptions) == currentToken) {
          await _refresh();
        }
        handler.resolve(await _retry(err.requestOptions));
      } on DioException catch (e) {
        handler.next(e);
      }
    }
  
    Future<void> _refresh() async {
      final refreshToken = await _tokenStorage.readRefreshToken();
  
      try {
        final response = await _plainDio.post<Map<String, dynamic>>(
          '/auth/mobile/refresh',
          data: {'refreshToken': refreshToken},
        );
        final data = response.data!;
        await _tokenStorage.save(
          accessToken: data['accessToken'] as String,
          refreshToken: data['refreshToken'] as String,
          refreshTokenExpiresAt:
              DateTime.parse(data['refreshTokenExpiresAt'] as String),
        );
      } on DioException catch (e) {
        final status = e.response?.statusCode;
        if (status == 400 || status == 401 || status == 403) {
          await _tokenStorage.clear();
        }
        rethrow;
      }
    }
  
    Future<Response<dynamic>> _retry(RequestOptions options) async {
      final token = await _tokenStorage.readAccessToken();
      options.headers['Authorization'] = 'Bearer $token';
      return _plainDio.fetch(options);
    }
  
    String? _tokenFrom(RequestOptions options) {
      final header = options.headers['Authorization'] as String?;
      return header?.replaceFirst('Bearer ', '');
    }
}
