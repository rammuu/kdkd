class LoginRequest {
  final String email, password;
  const LoginRequest({required this.email, required this.password});
  Map<String, dynamic> toJson() => {'email': email, 'password': password};
}

class AuthModel {
  final String accessToken, refreshToken;
  const AuthModel({required this.accessToken, required this.refreshToken});
  factory AuthModel.fromJson(Map<String, dynamic> j) =>
      AuthModel(accessToken: j['accessToken'], refreshToken: j['refreshToken']);
  Map<String, dynamic> toJson() => {
        'accessToken': accessToken,
        'refreshToken': refreshToken,
      };
}
