import 'package:flutter/material.dart';
import 'package:kdkd_mobile/common/appbar/custom_app_bar.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/feature/parent_collection/widgets/collection_detail_header.dart';
import 'package:kdkd_mobile/feature/parent_collection/widgets/deposit_history_list.dart';

class ParentCollectionDetailPage extends StatelessWidget {
  const ParentCollectionDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final collectionItem = {
      'name': '자전거',
      'price': 150000,
      'saved': 75000,
      'image': 'assets/images/kids_duck.png',
      'endDate': DateTime(2025, 12, 31),
    };

    final depositHistory = [
      {'date': '09.10', 'amount': 10000, 'memo': '용돈'},
      {'date': '09.03', 'amount': 10000, 'memo': '용돈'},
      {'date': '08.27', 'amount': 5000, 'memo': '심부름 보상'},
      {'date': '08.20', 'amount': 10000, 'memo': '용돈'},
      {'date': '08.13', 'amount': 10000, 'memo': '용돈'},
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        useBackspace: true,
        actionType: AppBarActionType.none,
      ),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            automaticallyImplyLeading: false,
            pinned: true,
            backgroundColor: AppColors.grayBG,
            elevation: 0,
            titleSpacing: 0,
            flexibleSpace: FlexibleSpaceBar(
              background: CollectionDetailHeader(
                collectionItem: collectionItem,
              ),
            ),
            toolbarHeight: 320, // Adjusted height
          ),
          DepositHistoryList(depositHistory: depositHistory),
        ],
      ),
    );
  }
}
