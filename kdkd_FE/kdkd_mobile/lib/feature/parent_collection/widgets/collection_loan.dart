import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kdkd_mobile/core/theme/fonts.dart';
import 'package:kdkd_mobile/core/theme/padding.dart';
import 'package:kdkd_mobile/feature/parent_common/models/child_account_model.dart';

class CollectionLoan extends StatelessWidget {
  final ChildAccountModel? selectedChild;

  const CollectionLoan({
    super.key,
    required this.selectedChild,
  });

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: selectedChild?.isLoan == true
          ? _buildLoanInfo()
          : Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppConst.padding),
                  child: Text(
                    "${selectedChild!.childName}님은 빌리기중이 아닙니다.",
                    style: AppFonts.thinbasic,
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
    );
  }

  Widget _buildLoanInfo() {
    final loanDay = selectedChild?.loanDay;
    final remainingDays = loanDay != null ? DateTime.now().difference(loanDay).inDays.abs() : 0;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 36),
          child: Text(
            "${selectedChild!.childName}님은 빌리기중입니다 남은 기간은 D-$remainingDays일 입니다",
            style: AppFonts.thinbasic,
          ),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 36),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                "빌린금액",
                style: AppFonts.titleLarge,
              ),
              const SizedBox(width: 16),
              Text(
                "${NumberFormat('#,###').format(selectedChild?.loanMoney ?? 0)}원",
                style: AppFonts.titleLarge,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
