import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoanOption {
  final double rate;
  final int amount;
  final String period;

  LoanOption({
    required this.rate,
    required this.amount,
    required this.period,
  });
}

// 선택된 옵션 상태
final selectedLoanOptionProvider = StateProvider<LoanOption?>((ref) => null);

// 옵션 리스트 (고정 값이면 Provider로)
final loanOptionsProvider = Provider<List<LoanOption>>((ref) {
  return [
    LoanOption(rate: 2, amount: 159000, period: "3개월 기준"),
    LoanOption(rate: 3, amount: 159000, period: "2개월"),
    LoanOption(rate: 5, amount: 159000, period: "1개월 보름"),
    LoanOption(rate: 6, amount: 159000, period: "1개월"),
  ];
});
