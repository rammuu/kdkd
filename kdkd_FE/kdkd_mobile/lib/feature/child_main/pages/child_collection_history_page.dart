import 'package:flutter/material.dart';
import 'package:kdkd_mobile/common/history_list/history_list_widget.dart';

// Mock Data
final List<Transaction> transactions = [
  Transaction(
    date: DateTime(2025, 9, 4),
    items: [
      TransactionItem(title: "스타벅스", amount: "-5,000원"),
      TransactionItem(title: "엄마", amount: "+200,000원"),
    ],
  ),
  Transaction(
    date: DateTime(2025, 9, 5),
    items: [
      TransactionItem(title: "올리브영", amount: "-14,000원"),
      TransactionItem(title: "강아빠", amount: "+150,000원"),
    ],
  ),
  Transaction(
    date: DateTime(2025, 9, 6),
    items: [
      TransactionItem(title: "올리브영", amount: "-14,000원"),
      TransactionItem(title: "강아빠", amount: "+150,000원"),
    ],
  ),
  Transaction(
    date: DateTime(2025, 9, 7),
    items: [
      TransactionItem(title: "올리브영", amount: "-14,000원"),
      TransactionItem(title: "강아빠", amount: "+150,000원"),
    ],
  ),
  Transaction(
    date: DateTime(2025, 9, 8),
    items: [
      TransactionItem(title: "올리브영", amount: "-14,000원"),
      TransactionItem(title: "강아빠", amount: "+150,000원"),
    ],
  ),
  Transaction(
    date: DateTime(2025, 9, 9),
    items: [],
  ),
  Transaction(
    date: DateTime(2025, 9, 10),
    items: [
      TransactionItem(title: "올리브영", amount: "-14,000원"),
      TransactionItem(title: "강아빠", amount: "+150,000원"),
      TransactionItem(title: "올리브영", amount: "-14,000원"),
      TransactionItem(title: "강아빠", amount: "+150,000원"),
    ],
  ),
];

class ParentCollectionHistoryPage extends StatelessWidget {
  const ParentCollectionHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return HistoryListWidget(
      appbarTitle: "지출 내역",
      data: transactions,
    );
  }
}
