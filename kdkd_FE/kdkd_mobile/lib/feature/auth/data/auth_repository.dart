import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/dio_client.dart';
import 'auth_api.dart';
import 'auth_models.dart';

final authApiProvider = Provider<AuthApi>(
  (ref) => AuthApi(ref.watch(dioProvider)),
);

class AuthRepository {
  final AuthApi api;
  AuthRepository(this.api);

  Future<AuthToken> login(String email, String pw) =>
      api.login(LoginRequest(email: email, password: pw));

  Future<void> logout() => api.logout();
}

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepository(ref.watch(authApiProvider)),
);
