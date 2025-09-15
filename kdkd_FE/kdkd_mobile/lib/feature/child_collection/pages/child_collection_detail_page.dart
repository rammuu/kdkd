import 'package:flutter/material.dart';
import 'package:kdkd_mobile/common/appbar/custom_app_bar.dart';
import 'package:kdkd_mobile/common/modal/custom_popup_modal.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/core/theme/fonts.dart';
import 'package:kdkd_mobile/feature/parent_collection/widgets/collection_detail_header.dart';
import 'package:kdkd_mobile/feature/parent_collection/widgets/deposit_history_list.dart';

class ChildCollectionDetailPage extends StatelessWidget {
  const ChildCollectionDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final collectionItem = {
      'name': '자전거',
      'price': 150000,
      'saved': 75000,
      'image': 'assets/images/collection.png',
      'endDate': DateTime(2025, 12, 31),
    };

    final depositHistory = [
      {'date': '09.10', 'amount': 10000, 'memo': '용돈'},
      {'date': '09.03', 'amount': 10000, 'memo': '용돈'},
      {'date': '08.27', 'amount': 5000, 'memo': '심부름 보상'},
      {'date': '08.20', 'amount': 10000, 'memo': '용돈'},
      {'date': '08.13', 'amount': 10000, 'memo': '용돈'},
    ];

    void showCancelModal() {
      CustomPopupModal.show(
        popupType: PopupType.two,
        context: context,
        confirmText: '더모으기',
        confirmText2: '해지하기',
        onConfirm: () {
          Navigator.pop(context);
          // step2
        },
        child: CancelModal(),
      );
    }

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
                onPressCancel: showCancelModal,
              ),
            ),
            toolbarHeight: 370, // Adjusted height
          ),
          DepositHistoryList(depositHistory: depositHistory),
        ],
      ),
    );
  }
}

class CancelModal extends StatelessWidget {
  const CancelModal({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '정말 해지 하시겠어요?',
          style: AppFonts.displaySmall.copyWith(color: AppColors.primary),
        ),
        SizedBox(
          height: 20,
        ),
        Text(
          '만기까지 8일 남았아요!',
          style: AppFonts.titleSmall.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          '조금만 더 모으면 갖고 싶은 건 가까워지고,\n습관은 평생 힘이 돼요.',
          style: AppFonts.titleSmall.copyWith(
            fontWeight: FontWeight.w600,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
