import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kdkd_mobile/common/history_list/history_list_widget.dart';
import 'package:kdkd_mobile/common/state/ui_state.dart';
import 'package:kdkd_mobile/feature/child_main/models/transaction.dart'
    as api_transaction;
import 'package:kdkd_mobile/feature/child_main/providers/transaction_provider.dart';

class ChildMainHistoryPage extends ConsumerStatefulWidget {
  const ChildMainHistoryPage({super.key});

  @override
  ConsumerState<ChildMainHistoryPage> createState() =>
      _ChildMainHistoryPageState();
}

class _ChildMainHistoryPageState extends ConsumerState<ChildMainHistoryPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(transactionHistoryProvider.notifier).fetchTransactionHistory();
    });
  }

  List<Transaction> _convertToHistoryTransactions(
    List<api_transaction.Transaction> apiTransactions,
  ) {
    final Map<String, List<TransactionItem>> groupedByDate = {};

    for (final transaction in apiTransactions) {
      final date = transaction.transactionDate;
      final item = TransactionItem(
        title: transaction.transactionSummary,
        amount: transaction.transactionType == '1'
            ? '+${transaction.transactionBalance}원'
            : '-${transaction.transactionBalance}원',
      );

      if (groupedByDate.containsKey(date)) {
        groupedByDate[date]!.add(item);
      } else {
        groupedByDate[date] = [item];
      }
    }

    return groupedByDate.entries.map((entry) {
      final dateString = entry.key;
      final dateParts = dateString.split('-');
      final year = int.parse(dateParts[0]);
      final month = int.parse(dateParts[1]);
      final day = int.parse(dateParts[2]);

      return Transaction(
        date: DateTime(year, month, day),
        items: entry.value,
      );
    }).toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  @override
  Widget build(BuildContext context) {
    final transactionState = ref.watch(transactionHistoryProvider);

    return transactionState.when(
      idle: () => const HistoryListWidget(
        appbarTitle: "지출 내역",
        data: [],
      ),
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      success: (data, isFallback, fromCache) {
        final transactions = _convertToHistoryTransactions(data.list);
        return HistoryListWidget(
          appbarTitle: "지출 내역",
          data: transactions,
        );
      },
      failure: (error, message) => const HistoryListWidget(
        appbarTitle: "지출 내역",
        data: [],
      ),
    );
  }
}
