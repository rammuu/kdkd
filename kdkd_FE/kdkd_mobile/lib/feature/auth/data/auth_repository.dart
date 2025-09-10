import 'auth_api.dart';
import 'auth_models.dart';

/// 인증 관련 Repository
class AuthRepository {
  final AuthApi api;
  AuthRepository(this.api);

  /// 소셜 로그인
  Future<AuthModel?> login(SocialType provider) {
    return api.login(provider);
  }

  /// 로그아웃
  Future<void> logout() => api.logout();

  /// 토큰 갱신
  Future<AuthModel> refresh(String refreshToken) => api.refresh(refreshToken);
}
