import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kdkd_mobile/feature/parent_collection/widgets/collection_loan.dart';
import 'package:kdkd_mobile/feature/parent_collection/widgets/collection_analysis_button.dart';
import 'package:kdkd_mobile/feature/parent_collection/widgets/collection_app_bar.dart';
import 'package:kdkd_mobile/feature/parent_collection/widgets/collection_auto_debit.dart';
import 'package:kdkd_mobile/feature/parent_collection/widgets/collection_spending_history.dart';
import 'package:kdkd_mobile/feature/parent_common/models/child_account_model.dart';
import 'package:kdkd_mobile/feature/parent_common/providers/selected_child_provider.dart';

class CollectionContent extends ConsumerWidget {
  final List<ChildAccountModel> childAccounts;
  final ChildAccountModel? selectedChild;

  const CollectionContent({
    super.key,
    required this.childAccounts,
    required this.selectedChild,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const double buttonAreaHeight = 60.0;
    const double buttonAreaMargin = 30.0;

    return Stack(
      children: [
        CustomScrollView(
          slivers: [
            CollectionAppBar(
              selectedValue: selectedChild?.childUuid ?? '',
              onChanged: (v) {
                ref.read(selectedChildProvider.notifier).selectChild(v);
              },
              children: childAccounts,
            ),
            CollectionAutoDebit(
              isAutoDebit: selectedChild?.isAutoDebit ?? false,
              onChanged: (val) {
                ref.read(selectedChildProvider.notifier).updateAutoDebit(val);
              },
            ),
            CollectionLoan(selectedChild: selectedChild),
            const CollectionSpendingHistory(),
            const SliverToBoxAdapter(
              child: SizedBox(height: buttonAreaHeight + buttonAreaMargin),
            ),
          ],
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: CollectionAnalysisButton(
            buttonAreaHeight: buttonAreaHeight,
            buttonAreaMargin: buttonAreaMargin,
          ),
        ),
      ],
    );
  }
}
