import 'package:flutter/material.dart';
import 'package:kdkd_mobile/common/card/custom_card.dart';
import 'package:kdkd_mobile/core/theme/fonts.dart';

class ChildCardSectionWidget extends StatelessWidget {
  const ChildCardSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.all(36),
      sliver: SliverToBoxAdapter(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '자녀 카드',
              style: AppFonts.titleMedium,
            ),
            const SizedBox(
              height: 16,
            ),
            const CustomCard(accountName: '강오리', accountNumber: '1234567-01-12345', balance: '1500000'),
          ],
        ),
      ),
    );
  }
}
