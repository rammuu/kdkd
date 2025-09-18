enum UserRole { parent, child }

class SignUpModel {
  final UserRole? userRole;
  final String? signupToken;
  final String? name;
  final String? phone;
  final String? birthDate;

  const SignUpModel({
    this.userRole,
    this.signupToken,
    this.name,
    this.phone,
    this.birthDate,
  });

  SignUpModel copyWith({
    UserRole? userRole,
    String? signupToken,
    String? name,
    String? phone,
    String? birthDate,
  }) {
    return SignUpModel(
      userRole: userRole ?? this.userRole,
      signupToken: signupToken ?? this.signupToken,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      birthDate: birthDate ?? this.birthDate,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userRole': userRole?.name,
      'signupToken': signupToken,
      'name': name,
      'phone': phone,
      'birthDate': birthDate,
    };
  }
}