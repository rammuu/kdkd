import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:kdkd_mobile/feature/auth/data/auth_api.dart';
import 'package:kdkd_mobile/feature/auth/data/auth_models.dart';

class GoogleLogin implements ISocialLogin {
  GoogleLogin(this._api, {GoogleSignIn? googleSignIn})
      : _googleSignIn = googleSignIn ?? GoogleSignIn.instance;

  final GoogleSignIn _googleSignIn;
  final AuthApi _api; // ← 서버 호출용
  bool _initialized = false;

  Future<void> init() async {
    
    if (_initialized) return;
    await _googleSignIn.initialize(
      serverClientId:
          "678298547490-05m9olv676jb5jfjkltnrnfjllc1la64.apps.googleusercontent.com", // Web Client ID
    );

    // 인증 이벤트 로그(선택)
    _googleSignIn.authenticationEvents.listen(
      (event) => debugPrint("AuthEvent: $event"),
      onError: (err) => debugPrint("AuthEvent Error: $err"),
    );

    _initialized = true;
  }

  @override
  Future<String?> login() async {
    try {
      await _googleSignIn.signOut();
      await _googleSignIn.disconnect().catchError((_) {});

      if (!_initialized) {
        await init();
      }

      // 명시적 로그인 (v7은 authenticate(), v6 이하는 signIn())
      final account = await _googleSignIn.authenticate();
      if (account == null) {
        debugPrint("Google Login canceled by user.");
        return null;
      }

      // ⬇️ 꼭 await!
      final auth = await account.authentication;
      final idToken = auth.idToken;

      debugPrint("Google ID Token prefix: ${idToken?.substring(0, 20)}");
      return idToken; // 서버로 전달
    } catch (e, st) {
      debugPrint("Google Login Error: $e\n$st");
      return null;
    }
  }

   /// 서버까지 교환해서 결과(로그인 성공 or 온보딩 필요)를 반환
  Future<GoogleLoginResult?> loginAndExchange() async {
    final idToken = await login();
    if (idToken == null) return null; // 사용자가 취소

    final result = await _api.loginWithGoogleIdToken(idToken);
    return result; // LoginOk or NeedOnboarding
  }

  @override
  Future<void> logout() async {
    try {
      await _googleSignIn.signOut(); // ✅ v7에서도 signOut은 그대로
    } catch (e) {
      debugPrint("Google Logout Error: $e");
    }
  }
}
