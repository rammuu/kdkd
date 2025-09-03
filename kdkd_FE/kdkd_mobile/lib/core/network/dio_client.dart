import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/app_config.dart';
import 'auth_interceptor.dart';

final dioProvider = Provider<Dio>((ref) {
  final cfg = ref.watch(appConfigProvider);

  final dio = Dio(
    BaseOptions(
      baseUrl: cfg.baseUrl,
      contentType: 'application/json',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  // TODO: 나중에 실제 토큰 로딩 로직으로 교체
  dio.interceptors.add(AuthInterceptor(loadAccessToken: () async => null));

  if (cfg.enableLog) {
    dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
  }
  return dio;
});
