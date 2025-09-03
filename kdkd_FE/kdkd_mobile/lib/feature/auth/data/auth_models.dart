class LoginRequest {
  final String email, password;
  const LoginRequest({required this.email, required this.password});
  Map<String, dynamic> toJson() => {'email': email, 'password': password};
}

class AuthToken {
  final String accessToken, refreshToken;
  const AuthToken({required this.accessToken, required this.refreshToken});
  factory AuthToken.fromJson(Map<String, dynamic> j) =>
      AuthToken(accessToken: j['accessToken'], refreshToken: j['refreshToken']);
  Map<String, dynamic> toJson() => {
    'accessToken': accessToken,
    'refreshToken': refreshToken,
  };
}
