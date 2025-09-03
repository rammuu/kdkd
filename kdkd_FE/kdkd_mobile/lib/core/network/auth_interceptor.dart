import 'package:dio/dio.dart';

typedef AccessTokenLoader = Future<String?> Function();

class AuthInterceptor extends Interceptor {
  final AccessTokenLoader loadAccessToken;
  AuthInterceptor({required this.loadAccessToken});

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await loadAccessToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    super.onRequest(options, handler);
  }
}
