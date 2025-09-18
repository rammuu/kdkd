// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class ChildAccountModel {
  final String childUuid;
  final int accountSeq;
  final String childName;
  final String accountNumber;
  final String childRemain;

  ChildAccountModel({
    required this.childUuid,
    required this.accountSeq,
    required this.childName,
    required this.accountNumber,
    required this.childRemain,
  });

  ChildAccountModel copyWith({
    String? childUuid,
    int? accountSeq,
    String? childName,
    String? accountNumber,
    String? childRemain,
  }) {
    return ChildAccountModel(
      childUuid: childUuid ?? this.childUuid,
      accountSeq: accountSeq ?? this.accountSeq,
      childName: childName ?? this.childName,
      accountNumber: accountNumber ?? this.accountNumber,
      childRemain: childRemain ?? this.childRemain,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'childUuid': childUuid,
      'accountSeq': accountSeq,
      'childName': childName,
      'accountNumber': accountNumber,
      'childRemain': childRemain,
    };
  }

  factory ChildAccountModel.fromMap(Map<String, dynamic> map) {
    return ChildAccountModel(
      childUuid: map['childUuid'] as String,
      accountSeq: map['accountSeq'] as int,
      childName: map['childName'] as String,
      accountNumber: map['accountNumber'] as String,
      childRemain: map['childRemain'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory ChildAccountModel.fromJson(String source) =>
      ChildAccountModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'ChildAccountModel(childUuid: $childUuid, accountSeq: $accountSeq, childName: $childName, accountNumber: $accountNumber, childRemain: $childRemain)';
  }

  @override
  bool operator ==(covariant ChildAccountModel other) {
    if (identical(this, other)) return true;

    return other.childUuid == childUuid &&
        other.accountSeq == accountSeq &&
        other.childName == childName &&
        other.accountNumber == accountNumber &&
        other.childRemain == childRemain;
  }

  @override
  int get hashCode {
    return childUuid.hashCode ^
        accountSeq.hashCode ^
        childName.hashCode ^
        accountNumber.hashCode ^
        childRemain.hashCode;
  }
}
