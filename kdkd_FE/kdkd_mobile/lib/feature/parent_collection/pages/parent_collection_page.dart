import 'package:flutter/material.dart';
import 'package:kdkd_mobile/core/theme/fonts.dart';
import 'package:kdkd_mobile/feature/parent_collection/widgets/collection_analysis_button.dart';
import 'package:kdkd_mobile/feature/parent_collection/widgets/collection_app_bar.dart';
import 'package:kdkd_mobile/feature/parent_collection/widgets/collection_auto_debit.dart';
import 'package:kdkd_mobile/feature/parent_collection/widgets/collection_spending_history.dart';

class ParentCollectionPage extends StatefulWidget {
  const ParentCollectionPage({super.key});

  @override
  State<ParentCollectionPage> createState() => _ParentCollectionPageState();
}

class _ParentCollectionPageState extends State<ParentCollectionPage> {
  String _selectedValue = 'child1';
  bool _isAutoDebitEnabled = true;

  @override
  Widget build(BuildContext context) {
    const double buttonAreaHeight = 60.0;
    const double buttonAreaMargin = 24.0;

    return Stack(
      children: [
        CustomScrollView(
          slivers: [
            CollectionAppBar(
              selectedValue: _selectedValue,
              onChanged: (v) {
                setState(() {
                  _selectedValue = v!;
                });
              },
            ),
            CollectionAutoDebit(
              isEnabled: _isAutoDebitEnabled,
              onChanged: (val) {
                setState(() {
                  _isAutoDebitEnabled = val;
                });
              },
            ),
            SliverToBoxAdapter(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 36),
                    child: Text(
                      "강오리님은 빌리기중입니다 남은 기간은 D-30일 입니다",
                      style: AppFonts.thinbasic,
                    ),
                  ),
                  SizedBox(
                    height: 7,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 36),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          "빌린금액",
                          style: AppFonts.titleLarge,
                        ),
                        SizedBox(
                          width: 16,
                        ),
                        Text(
                          "150,000원",
                          style: AppFonts.titleLarge,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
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
