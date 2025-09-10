import 'package:kdkd_mobile/feature/auth/data/auth_api.dart';

class KakaoLogin implements ISocialLogin {
  @override
  Future<String?> login() async {
    // TODO: Implement Kakao Login using the 'kakao_flutter_sdk_user' package.
    /*
    try {
      bool isInstalled = await isKakaoTalkInstalled();
      OAuthToken token = isInstalled
          ? await UserApi.instance.loginWithKakaoTalk()
          : await UserApi.instance.loginWithKakaoAccount();
      
      // Note: Kakao SDK v2 may not directly provide an ID token.
      // The common practice is for the backend to validate the access token.
      // This is an example, and you should use the value agreed upon with your backend.
      return token.accessToken;
    } catch (e) {
      print('Kakao Login Error: $e');
      return null;
    }
    */
    print('Kakao login is not implemented yet.');
    return null;
  }

  @override
  Future<void> logout() async {
    // TODO: Implement Kakao Logout
    /*
    try {
      await UserApi.instance.logout();
      print('Kakao logout success');
    } catch (e) {
      print('Kakao Logout Error: $e');
    }
    */
  }
}
