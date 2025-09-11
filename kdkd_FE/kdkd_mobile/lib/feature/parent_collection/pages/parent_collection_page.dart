import 'package:flutter/material.dart';
import 'package:kdkd_mobile/feature/parent_collection/widgets/collection_analysis_button.dart';
import 'package:kdkd_mobile/feature/parent_collection/widgets/collection_app_bar.dart';
import 'package:kdkd_mobile/feature/parent_collection/widgets/collection_auto_debit.dart';
import 'package:kdkd_mobile/feature/parent_collection/widgets/collection_box.dart';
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
            // ! TODO 위젯 패딩 지웠음
            const CollectionBox(),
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
