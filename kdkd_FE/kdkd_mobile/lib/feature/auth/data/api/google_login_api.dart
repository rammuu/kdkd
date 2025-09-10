import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:kdkd_mobile/feature/auth/data/auth_api.dart';

class GoogleLogin implements ISocialLogin {
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  GoogleLogin() {
    // 초기화 (clientId, serverClientId 필요시 지정)
    unawaited(
      _googleSignIn
          .initialize(
        // clientId: "YOUR_WEB_CLIENT_ID.apps.googleusercontent.com",
        // serverClientId: "259625183858-9uliqh3j9srdi6i1osfbml1sl8m8l7fb.apps.googleusercontent.com",
        serverClientId: "678298547490-05m9olv676jb5jfjkltnrnfjllc1la64.apps.googleusercontent.com",
      )
          .then((_) {
        // 인증 이벤트 리스너
        _googleSignIn.authenticationEvents.listen(
          (event) => debugPrint("AuthEvent: $event"),
          onError: (err) => debugPrint("AuthEvent Error: $err"),
        );

        // 경량 인증 시도 (자동 로그인)
        _googleSignIn.attemptLightweightAuthentication();
      }),
    );
  }

  @override
  Future<String?> login() async {
    try {
      final account = await _googleSignIn.authenticate();

      final auth = account.authentication;
      print("Google ID Token: ${auth.idToken}");
      return auth.idToken; // ✅ 서버에 전달할 토큰
    } catch (e) {
      debugPrint("Google Login Error: $e");
      return null;
    }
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
