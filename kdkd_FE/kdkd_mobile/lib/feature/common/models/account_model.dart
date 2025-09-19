import 'dart:convert';

class AccountModel {
  final String userUuid;
  final String bankName;
  final String accountNumber;
  final String accountPassword;

  AccountModel({
    required this.userUuid,
    required this.bankName,
    required this.accountNumber,
    required this.accountPassword,
  });

  AccountModel copyWith({
    String? userUuid,
    String? bankName,
    String? accountNumber,
    String? accountPassword,
  }) {
    return AccountModel(
      userUuid: userUuid ?? this.userUuid,
      bankName: bankName ?? this.bankName,
      accountNumber: accountNumber ?? this.accountNumber,
      accountPassword: accountPassword ?? this.accountPassword,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'userUuid': userUuid,
      'bankName': bankName,
      'accountNumber': accountNumber,
      'accountPassword': accountPassword,
    };
  }

  factory AccountModel.fromMap(Map<String, dynamic> map) {
    return AccountModel(
      userUuid: map['userUuid'] as String,
      bankName: map['bankName'] as String,
      accountNumber: map['accountNumber'] as String,
      accountPassword: map['accountPassword'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory AccountModel.fromJson(String source) => AccountModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'AccountModel(userUuid: $userUuid, bankName: $bankName, accountNumber: $accountNumber, accountPassword: $accountPassword)';
  }

  @override
  bool operator ==(covariant AccountModel other) {
    if (identical(this, other)) return true;

    return other.userUuid == userUuid &&
        other.bankName == bankName &&
        other.accountNumber == accountNumber &&
        other.accountPassword == accountPassword;
  }

  @override
  int get hashCode {
    return userUuid.hashCode ^ bankName.hashCode ^ accountNumber.hashCode ^ accountPassword.hashCode;
  }
}
