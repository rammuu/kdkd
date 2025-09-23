import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kdkd_mobile/common/appbar/custom_app_bar.dart';
import 'package:kdkd_mobile/common/modal/custom_popup_modal.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/core/theme/fonts.dart';
import 'package:kdkd_mobile/feature/child_collection/models/collection_model.dart';
import 'package:kdkd_mobile/feature/child_collection/repositories/collection_api.dart';
import 'package:kdkd_mobile/feature/parent_collection/widgets/collection_detail_header.dart';
import 'package:kdkd_mobile/feature/parent_collection/widgets/deposit_history_list.dart';
import 'package:kdkd_mobile/routes/app_routes.dart';

class ChildCollectionDetailPage extends ConsumerWidget {
  final String? boxUuid;

  const ChildCollectionDetailPage({
    super.key,
    this.boxUuid,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (boxUuid == null) {
      return Scaffold(
        backgroundColor: Colors.white,
        appBar: CustomAppBar(
          useBackspace: true,
          actionType: AppBarActionType.none,
        ),
        body: const Center(
          child: Text('잘못된 접근입니다.'),
        ),
      );
    }

    return FutureBuilder<CollectionModel>(
      future: ref.read(collectionApiProvider).getCollectionDetail(boxUuid!),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: CustomAppBar(
              useBackspace: true,
              actionType: AppBarActionType.none,
            ),
            body: const Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (snapshot.hasError) {
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: CustomAppBar(
              useBackspace: true,
              actionType: AppBarActionType.none,
            ),
            body: Center(
              child: Text('에러: ${snapshot.error}'),
            ),
          );
        }

        final collection = snapshot.data!;

        // 기존 형식으로 변환 (CollectionDetailHeader가 기대하는 형식)
        final collectionItem = {
          'name': collection.boxName,
          'price': collection.remain, // 현재까지 모은 금액 (총 금액으로 표시)
          'saved': collection.remain, // 현재까지 모은 금액
          'image': collection.imageUrl ?? 'assets/images/collection.png',
          'endDate': DateTime(2025, 12, 31), // TODO: API에서 endDate 제공 시 수정
          'remaining': collection.target - collection.remain, // 남은 금액
        };

        // TODO: API에서 입금 내역 받아오도록 수정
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
              // TODO: 해지 API 호출
            },
            child: CancelModal(),
          );
        }

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: CustomAppBar(
            useBackspace: true,
            actionType: AppBarActionType.edit,
            onActionPressed: () {
              print('Edit button pressed!');
              print('Collection data: ${collection.boxName}');
              context.push(AppRoutes.childCollectionEdit, extra: collection);
            },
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
                toolbarHeight: 320,
              ),
              DepositHistoryList(depositHistory: depositHistory),
            ],
          ),
        );
      },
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
