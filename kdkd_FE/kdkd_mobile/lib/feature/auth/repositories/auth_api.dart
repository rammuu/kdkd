import 'dart:convert';


import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kdkd_mobile/core/network/dio_client.dart';
import 'package:kdkd_mobile/feature/auth/models/auth_model.dart';
import 'package:kdkd_mobile/feature/auth/repositories/google_login.dart';
import 'package:kdkd_mobile/feature/auth/repositories/kakao_login_api.dart';

/// --- 소셜 로그인 인터페이스 ---
abstract class ISocialLogin {
  /// 로그인 시도 후 idToken 반환 (실패/취소 시 null)
  Future<String?> login();

  /// 소셜 로그아웃
  Future<void> logout();
}

/// 지원하는 소셜 로그인 타입
enum SocialType { google, kakao }

class AuthApi {
  final Dio dio;

  // 생성자에서 this를 넘겨야 하므로 late로 선언하고 본문에서 초기화
  late final Map<SocialType, ISocialLogin> _socialLogins;

  // 마지막으로 로그인한 provider 기록 (로그아웃 시 사용)
  SocialType? _lastLoginProvider;

  AuthApi(this.dio) {
    _socialLogins = {
      // ⬇ GoogleLogin이 AuthApi를 인자로 받도록 수정
      SocialType.google: GoogleLogin(this),
      SocialType.kakao: KakaoLogin(),
    };
  }

  /// ✅ Google 전용: idToken -> 서버 교환 (GoogleLogin에서 호출)
  Future<GoogleLoginResult> loginWithGoogleIdToken(String idToken) async {
    final res = await dio.post(
      '/auth/login/google',
      data: {'idToken': idToken},
      options: Options(headers: {'Content-Type': 'application/json'}),
    );

    final data = res.data is Map<String, dynamic>
        ? res.data as Map<String, dynamic>
        : jsonDecode(res.data as String) as Map<String, dynamic>;

    return GoogleLoginResult.fromJson(data);
  }

  /// 공통 소셜 로그인 메서드
  Future<AuthModel?> login(SocialType provider) async {
    try {
      final socialLoginStrategy = _socialLogins[provider];
      if (socialLoginStrategy == null) {
        throw Exception('지원하지 않는 소셜 로그인: $provider');
      }

      // 소셜 로그인 후 idToken 획득
      final idToken = await socialLoginStrategy.login();

      if (idToken == null) {
        // 로그인 실패 또는 사용자가 취소
        return null;
      }

      // 서버에 idToken 전달 → JWT 발급 요청
      final res = await dio.post(
        '/auth/login/${provider.name.toLowerCase()}', // 동적 엔드포인트
        data: {
          'idToken': idToken,
        },
      );

      // 마지막 로그인 provider 저장
      _lastLoginProvider = provider;
      return AuthModel.fromJson(Map<String, dynamic>.from(res.data));
    } catch (e) {
      // $provider 로그인 API 오류: $e
      // API 실패 시 소셜 세션 정리
      await _socialLogins[provider]?.logout();
      return null;
    }
  }

  /// 소셜 로그아웃 + 백엔드 로그아웃
  Future<void> logout() async {
    try {
      // 마지막으로 사용한 provider 로그아웃
      if (_lastLoginProvider != null) {
        await _socialLogins[_lastLoginProvider]?.logout();
        _lastLoginProvider = null;
      } else {
        // 기록이 없으면 모든 provider에 대해 로그아웃 시도
        for (final socialLogin in _socialLogins.values) {
          await socialLogin.logout();
        }
      }

      // 백엔드 로그아웃 요청
      await dio.post('/auth/logout');
    } catch (e) {
      // 로그아웃 오류: $e
    }
  }

  /// 토큰 재발급
  Future<AuthModel> refresh(String refreshToken) async {
    final res = await dio.post(
      '/auth/refresh',
      data: {'refreshToken': refreshToken},
    );
    return AuthModel.fromJson(Map<String, dynamic>.from(res.data));
  }
}

// Provider 등록
final authApiProvider = Provider<AuthApi>((ref) {
  final dio = ref.watch(dioProvider);
  return AuthApi(dio);
});
