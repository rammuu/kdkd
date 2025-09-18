import 'package:kdkd_mobile/feature/parent_common/models/child_account_model.dart';

final List<ChildAccountModel> mockChildAccounts = [
  ChildAccountModel(
    childUuid: 'child-uuid-1',
    accountSeq: 1,
    childName: '강오리',
    accountNumber: '123-456-789',
    childRemain: '150000',
    isAutoDebit: true,
    autoDebitMoney: 30000,
    autoDebitDay: 15, // 매월 15일
    isLoan: true,
    loanMoney: 100000,
    loanDay: DateTime(2026, 1, 5),
  ),
  ChildAccountModel(
    childUuid: 'child-uuid-2',
    accountSeq: 2,
    childName: '강돼지',
    accountNumber: '987-654-321',
    childRemain: '75000',
    isAutoDebit: false,
    autoDebitMoney: 0,
    autoDebitDay: null,
    isLoan: false,
    loanMoney: 0,
    loanDay: null,
  ),
  ChildAccountModel(
    childUuid: 'child-uuid-3',
    accountSeq: 3,
    childName: '강햄토리',
    accountNumber: '555-123-456',
    childRemain: '200000',
    isAutoDebit: true,
    autoDebitMoney: 50000,
    autoDebitDay: 10, // 매월 10일
    isLoan: false,
    loanMoney: 0,
    loanDay: null,
  ),
];
