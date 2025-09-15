import 'package:flutter/material.dart';
import 'package:kdkd_mobile/common/appbar/custom_app_bar.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';

// Data Models
class Transaction {
  final DateTime date;
  final List<TransactionItem> items;

  Transaction({required this.date, required this.items});
}

class TransactionItem {
  final String title;
  final String amount;

  TransactionItem({required this.title, required this.amount});
}

// Mock Data
final List<Transaction> _transactions = [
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
    return Scaffold(
      appBar: CustomAppBar(title: "지출 내역", useBackspace: true),
      body: CustomScrollView(
        slivers: [
          _HistoryAppBar(transactions: _transactions),
          const SliverToBoxAdapter(child: SizedBox(height: 20)),
          if (_transactions.isEmpty)
            const _EmptyTransactionMessage()
          else
            _TransactionList(transactions: _transactions),
        ],
      ),
    );
  }
}

class _HistoryAppBar extends StatelessWidget {
  const _HistoryAppBar({required this.transactions});

  final List<Transaction> transactions;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      toolbarHeight: 70,
      pinned: true,
      elevation: 12.0,
      automaticallyImplyLeading: false,
      flexibleSpace: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 36,
          vertical: 16,
        ),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFFAEFFDC).withOpacity(0.1),
              const Color(0xFF9B6BFF).withOpacity(0.1),
            ],
          ),
        ),
        child: Text(
          "9월",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(0),
        child: Container(
          height: 4,
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF6C4CAF).withOpacity(0.3),
                blurRadius: 11.8,
                offset: const Offset(0, 6),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyTransactionMessage extends StatelessWidget {
  const _EmptyTransactionMessage();

  @override
  Widget build(BuildContext context) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Container(
        color: AppColors.white,
        child: const Center(
          child: Text(
            "소비 내역이 없어요",
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
        ),
      ),
    );
  }
}

class _TransactionList extends StatelessWidget {
  const _TransactionList({required this.transactions});

  final List<Transaction> transactions;

  @override
  Widget build(BuildContext context) {
    return SliverFillRemaining(
      hasScrollBody: true,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 36,
          vertical: 24,
        ),
        color: AppColors.white,
        child: ListView.separated(
          physics: const NeverScrollableScrollPhysics(),
          itemCount: transactions.length,
          separatorBuilder: (context, index) => const SizedBox(height: 36),
          itemBuilder: (context, index) {
            final tx = transactions[index];
            return _TransactionDayItem(transaction: tx);
          },
        ),
      ),
    );
  }
}

class _TransactionDayItem extends StatelessWidget {
  const _TransactionDayItem({required this.transaction});

  final Transaction transaction;

  @override
  Widget build(BuildContext context) {
    const weekdays = ["월", "화", "수", "목", "금", "토", "일"];
    final weekday = weekdays[transaction.date.weekday - 1];
    final date = transaction.date;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "${date.day}일 $weekday요일",
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 8),
        ...transaction.items.map((item) {
          return _TransactionDetailRow(item: item);
        }),
      ],
    );
  }
}

class _TransactionDetailRow extends StatelessWidget {
  const _TransactionDetailRow({required this.item});

  final TransactionItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: AppColors.graySoft,
            width: .5,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            item.title,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              letterSpacing: -.5,
            ),
          ),
          Text(
            item.amount,
            style: TextStyle(
              color: item.amount.startsWith('-') ? AppColors.grayMedium : AppColors.primary,
              fontWeight: FontWeight.w600,
              fontSize: 14,
              letterSpacing: -.5,
            ),
          ),
        ],
      ),
    );
  }
}
