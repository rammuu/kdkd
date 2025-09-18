import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:kdkd_mobile/common/state/ui_state.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/feature/parent_collection/providers/spending_history_provider.dart';
import 'package:kdkd_mobile/feature/parent_collection/providers/spending_history_detail_provider.dart';
import 'package:kdkd_mobile/feature/parent_common/providers/selected_child_provider.dart';
import 'package:kdkd_mobile/routes/app_routes.dart';

class CollectionSpendingHistory extends ConsumerWidget {
  const CollectionSpendingHistory({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final spendingHistoryState = ref.watch(spendingHistoryProvider);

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
          ...spendingHistoryState.when(
            idle: () => [const SizedBox()],
            loading: () => [
              const Center(
                child: CircularProgressIndicator(),
              ),
            ],
            success: (data, isFallback, fromCache) => data.map((item) {
              return Consumer(
                builder: (context, ref, child) {
                  return _SpendingHistoryItem(
                    accountItemSeq: item.accountItemSeq,
                    store: item.merchantName,
                    amount: item.paymentBalance,
                    date: DateFormat('MM.dd').format(item.transactionDateTime),
                    onTap: () {
                      final selectedChild = ref.read(selectedChildProvider);
                      if (selectedChild != null) {
                        context.push('${AppRoutes.parentCollectionSpendDetail}?childUuid=${selectedChild.childUuid}&accountItemSeq=${item.accountItemSeq}');
                      }
                    },
                  );
                },
              );
            }).toList(),
            failure: (error, message) => [
              Text(
                message ?? 'Failed to load spending history',
                style: const TextStyle(color: Colors.red),
              ),
            ],
          ),
        ]),
      ),
    );
  }
}

class _SpendingHistoryItem extends StatelessWidget {
  final String accountItemSeq;
  final String store;
  final int amount;
  final String date;
  final VoidCallback? onTap;

  const _SpendingHistoryItem({
    required this.accountItemSeq,
    required this.store,
    required this.amount,
    required this.date,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isExpense = amount < 0;
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0),
        child: Row(
          children: [
            Text(date, style: const TextStyle(color: AppColors.grayMedium, fontSize: 12)),
            const SizedBox(width: 16),
            Expanded(child: Text(store, style: const TextStyle(fontWeight: FontWeight.w500))),
            Text(
              '${NumberFormat('#,###').format(amount)}원',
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
