import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/routes/app_routes.dart';

class CollectionSpendingHistory extends StatelessWidget {
  const CollectionSpendingHistory({super.key});

  @override
  Widget build(BuildContext context) {
    final spendingHistory = [
      {'store': '문구점', 'amount': -5000, 'date': '09.10'},
      {'store': '편의점', 'amount': -2500, 'date': '09.09'},
      {'store': '엄마', 'amount': 10000, 'date': '09.09'},
      {'store': 'PC방', 'amount': -3000, 'date': '09.08'},
    ];

    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 36.0),
      sliver: SliverList(
        delegate: SliverChildListDelegate([
          GestureDetector(
            onTap: () => context.push(
              AppRoutes.parentCollectionHistory,
            ),
            child: const Text(
              '지출 내역 >',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 16),
          ...spendingHistory.map((item) {
            return _SpendingHistoryItem(
              store: item['store'] as String,
              amount: item['amount'] as int,
              date: item['date'] as String,
            );
          }),
        ]),
      ),
    );
  }
}

class _SpendingHistoryItem extends StatelessWidget {
  final String store;
  final int amount;
  final String date;

  const _SpendingHistoryItem({required this.store, required this.amount, required this.date});

  @override
  Widget build(BuildContext context) {
    final isExpense = amount < 0;
    return GestureDetector(
      onTap: () {
        context.push(AppRoutes.parentCollectionSpendDetail);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0),
        child: Row(
          children: [
            Text(date, style: const TextStyle(color: AppColors.grayMedium, fontSize: 12)),
            const SizedBox(width: 16),
            Expanded(child: Text(store, style: const TextStyle(fontWeight: FontWeight.w500))),
            Text(
              '$amount원',
              style: TextStyle(
                color: isExpense ? Colors.black : AppColors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
