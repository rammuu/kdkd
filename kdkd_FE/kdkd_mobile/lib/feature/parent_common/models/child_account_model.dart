// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class ChildAccountModel {
  final String childUuid;
  final int? accountSeq;
  final String childName;
  final String? accountNumber;
  final int? childRemain;

  final bool? isAutoDebit;
  final int? autoDebitMoney;
  final int? autoDebitDay;
  final String? autoDebitTime;

  final bool? isLoan;
  final int? loanMoney;
  final DateTime? loanDay;

  ChildAccountModel({
    required this.childUuid,
    this.accountSeq,
    required this.childName,
    this.accountNumber,
    this.childRemain,
    this.isAutoDebit,
    this.autoDebitMoney,
    this.autoDebitDay,
    this.autoDebitTime,
    this.isLoan,
    this.loanMoney,
    this.loanDay,
  });

  ChildAccountModel copyWith({
    String? childUuid,
    int? accountSeq,
    String? childName,
    String? accountNumber,
    int? childRemain,
    bool? isAutoDebit,
    int? autoDebitMoney,
    int? autoDebitDay,
    String? autoDebitTime,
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
      autoDebitTime: autoDebitTime ?? this.autoDebitTime,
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
      'autoDebitTime': autoDebitTime,
      'isLoan': isLoan,
      'loanMoney': loanMoney,
      'loanDay': loanDay?.millisecondsSinceEpoch,
    };
  }

  factory ChildAccountModel.fromMap(Map<String, dynamic> map) {
    return ChildAccountModel(
      childUuid: map['childUuid'] as String,
      accountSeq: map['accountSeq'] != null ? map['accountSeq'] as int : null,
      childName: map['childName'] as String,
      accountNumber: map['accountNumber'] != null ? map['accountNumber'] as String : null,
      childRemain: map['childRemain'] != null ? map['childRemain'] as int : null,
      isAutoDebit: map['isAutoDebit'] != null ? map['isAutoDebit'] as bool : null,
      autoDebitMoney: map['autoDebitMoney'] != null ? map['autoDebitMoney'] as int : null,
      autoDebitDay: map['autoDebitDay'] != null ? map['autoDebitDay'] as int : null,
      autoDebitTime: map['autoDebitTime'] != null ? map['autoDebitTime'] as String : null,
      isLoan: map['isLoan'] != null ? map['isLoan'] as bool : null,
      loanMoney: map['loanMoney'] != null ? map['loanMoney'] as int : null,
      loanDay: map['loanDay'] != null ? DateTime.fromMillisecondsSinceEpoch(map['loanDay'] as int) : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory ChildAccountModel.fromJson(String source) =>
      ChildAccountModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'ChildAccountModel(childUuid: $childUuid, accountSeq: $accountSeq, childName: $childName, accountNumber: $accountNumber, childRemain: $childRemain, isAutoDebit: $isAutoDebit, autoDebitMoney: $autoDebitMoney, autoDebitDay: $autoDebitDay, autoDebitTime: $autoDebitTime, isLoan: $isLoan, loanMoney: $loanMoney, loanDay: $loanDay)';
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
        other.autoDebitTime == autoDebitTime &&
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
        autoDebitTime.hashCode ^
        isLoan.hashCode ^
        loanMoney.hashCode ^
        loanDay.hashCode;
  }
}
