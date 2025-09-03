import 'package:dio/dio.dart';

import 'auth_models.dart';

class AuthApi {
  final Dio _dio;
  AuthApi(this._dio);

  Future<AuthToken> login(LoginRequest body) async {
    final res = await _dio.post('/auth/login', data: body.toJson());
    return AuthToken.fromJson(Map<String, dynamic>.from(res.data));
  }

  Future<void> logout() => _dio.post('/auth/logout');

  Future<AuthToken> refresh(String refreshToken) async {
    final res = await _dio.post(
      '/auth/refresh',
      data: {'refreshToken': refreshToken},
    );
    return AuthToken.fromJson(Map<String, dynamic>.from(res.data));
  }
}
