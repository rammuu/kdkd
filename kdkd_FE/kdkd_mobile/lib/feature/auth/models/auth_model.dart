class LoginRequest {
  final String email, password;
  const LoginRequest({required this.email, required this.password});
  Map<String, dynamic> toJson() => {'email': email, 'password': password};
}

class AuthModel {
  final String? accessToken;
  final String? refreshToken;
  final String? userUuid;
  final int? expiresIn;

  final bool? onboardingRequired;
  final String? signupToken;
  final bool? newUser;

  const AuthModel({
    this.accessToken,
    this.refreshToken,
    this.userUuid,
    this.expiresIn,
    this.onboardingRequired,
    this.signupToken,
    this.newUser,
  });

  factory AuthModel.fromJson(Map<String, dynamic> j) => AuthModel(
        accessToken: j['accessToken'] as String?,
        refreshToken: j['refreshToken'] as String?,
        userUuid: j['userUuid'] as String?,
        expiresIn: (j['expiresIn'] as num?)?.toInt(),
        onboardingRequired: j['onboardingRequired'] as bool?,
        signupToken: j['signupToken'] as String?,
        newUser: j['newUser'] as bool?,
      );

  Map<String, dynamic> toJson() => {
        'accessToken': accessToken,
        'refreshToken': refreshToken,
        'userUuid': userUuid,
        'expiresIn': expiresIn,
        'onboardingRequired': onboardingRequired,
        'signupToken': signupToken,
        'newUser': newUser,
      };

  bool get isExistingUser => accessToken != null && refreshToken != null;
  bool get isNewUser => onboardingRequired == true && signupToken != null;
}

// ===== 구글 로그인 결과 모델 =====
class GoogleLoginResult {
  final String? accessToken;
  final String? refreshToken;
  final String? userUuid;
  final int? expiresIn;

  final bool? onboardingRequired;
  final String? signupToken;
  final bool? newUser;

  const GoogleLoginResult({
    this.accessToken,
    this.refreshToken,
    this.userUuid,
    this.expiresIn,
    this.onboardingRequired,
    this.signupToken,
    this.newUser,
  });

  factory GoogleLoginResult.fromJson(Map<String, dynamic> j) => GoogleLoginResult(
        accessToken: j['accessToken'] as String?,
        refreshToken: j['refreshToken'] as String?,
        userUuid: j['userUuid'] as String?,
        expiresIn: (j['expiresIn'] as num?)?.toInt(),
        onboardingRequired: j['onboardingRequired'] as bool?,
        signupToken: j['signupToken'] as String?,
        newUser: j['newUser'] as bool?,
      );

  bool get isLoginOk => accessToken != null;
  bool get needOnboarding => onboardingRequired == true && signupToken != null;
}
