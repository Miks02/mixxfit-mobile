import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mixxfit/app/network/auth_interceptor.dart';
import 'package:mixxfit/app/storage/token_storage.dart';

final dioProvider = Provider<Dio>((ref) {
  final dioOptions = BaseOptions(
    baseUrl: "http://10.0.2.2:5181/",
    connectTimeout: const Duration(seconds: 5),
    receiveTimeout: const Duration(seconds: 5),
    headers: {Headers.acceptHeader: Headers.jsonContentType},
  );

  final dio = Dio(dioOptions);

  final plainDio = Dio(dioOptions);

  if (kDebugMode) {
    dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
  }

  dio.interceptors.add(
    AuthInterceptor(
      tokenStorage: ref.watch(tokenStorageProvider),
      plainDio: plainDio,
    ),
  );

  ref.onDispose(dio.close);
  return dio;
});
