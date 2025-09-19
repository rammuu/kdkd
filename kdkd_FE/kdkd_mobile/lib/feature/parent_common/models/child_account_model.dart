// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class ChildAccountModel {
  final String childUuid;
  final int accountSeq;
  final String childName;
  final String accountNumber;
  final String childRemain;

  final bool isAutoDebit;
  final int autoDebitMoney;
  final int? autoDebitDay; // 0 < 30

  final bool isLoan;
  final int loanMoney;
  final DateTime? loanDay;

  ChildAccountModel({
    required this.childUuid,
    required this.accountSeq,
    required this.childName,
    required this.accountNumber,
    required this.childRemain,
    this.isAutoDebit = false,
    this.autoDebitMoney = 0,
    this.autoDebitDay,
    this.isLoan = false,
    this.loanMoney = 0,
    this.loanDay,
  });

  ChildAccountModel copyWith({
    String? childUuid,
    int? accountSeq,
    String? childName,
    String? accountNumber,
    String? childRemain,
    bool? isAutoDebit,
    int? autoDebitMoney,
    int? autoDebitDay,
    bool? isLoan,
    int? loanMoney,
    DateTime? loanDay,
  }) {
    return ChildAccountModel(
      childUuid: childUuid ?? this.childUuid,
      accountSeq: accountSeq ?? this.accountSeq,
      childName: childName ?? this.childName,
      accountNumber: accountNumber ?? this.accountNumber,
      childRemain: childRemain ?? this.childRemain,
      isAutoDebit: isAutoDebit ?? this.isAutoDebit,
      autoDebitMoney: autoDebitMoney ?? this.autoDebitMoney,
      autoDebitDay: autoDebitDay ?? this.autoDebitDay,
      isLoan: isLoan ?? this.isLoan,
      loanMoney: loanMoney ?? this.loanMoney,
      loanDay: loanDay ?? this.loanDay,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'childUuid': childUuid,
      'accountSeq': accountSeq,
      'childName': childName,
      'accountNumber': accountNumber,
      'childRemain': childRemain,
      'isAutoDebit': isAutoDebit,
      'autoDebitMoney': autoDebitMoney,
      'autoDebitDay': autoDebitDay,
      'isLoan': isLoan,
      'loanMoney': loanMoney,
      'loanDay': loanDay?.millisecondsSinceEpoch,
    };
  }

  factory ChildAccountModel.fromMap(Map<String, dynamic> map) {
    return ChildAccountModel(
      childUuid: map['childUuid'] as String,
      accountSeq: map['accountSeq'] as int,
      childName: map['childName'] as String,
      accountNumber: map['accountNumber'] as String,
      childRemain: map['childRemain'] as String,
      isAutoDebit: map['isAutoDebit'] as bool,
      autoDebitMoney: map['autoDebitMoney'] as int,
      autoDebitDay: map['autoDebitDay'] != null ? map['autoDebitDay'] as int : null,
      isLoan: map['isLoan'] as bool,
      loanMoney: map['loanMoney'] as int,
      loanDay: map['loanDay'] != null ? DateTime.fromMillisecondsSinceEpoch(map['loanDay'] as int) : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory ChildAccountModel.fromJson(String source) =>
      ChildAccountModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'ChildAccountModel(childUuid: $childUuid, accountSeq: $accountSeq, childName: $childName, accountNumber: $accountNumber, childRemain: $childRemain, isAutoDebit: $isAutoDebit, autoDebitMoney: $autoDebitMoney, autoDebitDay: $autoDebitDay, isLoan: $isLoan, loanMoney: $loanMoney, loanDay: $loanDay)';
  }

  @override
  bool operator ==(covariant ChildAccountModel other) {
    if (identical(this, other)) return true;

    return other.childUuid == childUuid &&
        other.accountSeq == accountSeq &&
        other.childName == childName &&
        other.accountNumber == accountNumber &&
        other.childRemain == childRemain &&
        other.isAutoDebit == isAutoDebit &&
        other.autoDebitMoney == autoDebitMoney &&
        other.autoDebitDay == autoDebitDay &&
        other.isLoan == isLoan &&
        other.loanMoney == loanMoney &&
        other.loanDay == loanDay;
  }

  @override
  int get hashCode {
    return childUuid.hashCode ^
        accountSeq.hashCode ^
        childName.hashCode ^
        accountNumber.hashCode ^
        childRemain.hashCode ^
        isAutoDebit.hashCode ^
        autoDebitMoney.hashCode ^
        autoDebitDay.hashCode ^
        isLoan.hashCode ^
        loanMoney.hashCode ^
        loanDay.hashCode;
  }
}
