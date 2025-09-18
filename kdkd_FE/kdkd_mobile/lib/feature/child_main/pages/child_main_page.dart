import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kdkd_mobile/common/container/custom_container.dart';
import 'package:kdkd_mobile/common/state/ui_state.dart';
import 'package:kdkd_mobile/core/theme/fonts.dart';
import 'package:kdkd_mobile/feature/child_main/data/mock_data.dart';
import 'package:kdkd_mobile/feature/child_main/models/account_info.dart';
import 'package:kdkd_mobile/feature/child_main/models/loan_info.dart';
import 'package:kdkd_mobile/feature/child_main/providers/transaction_provider.dart';
import 'package:kdkd_mobile/feature/child_mission/models/misson_model.dart';
import 'package:kdkd_mobile/feature/child_mission/widgets/mission_list_item.dart';
import 'package:kdkd_mobile/feature/parent_main/widgets/monthly_and_expense_card_widget.dart';
import 'package:kdkd_mobile/feature/parent_main/widgets/parent_card_widget.dart';
import 'package:kdkd_mobile/routes/app_routes.dart';

class ChildMainPage extends ConsumerStatefulWidget {
  const ChildMainPage({super.key});

  @override
  ConsumerState<ChildMainPage> createState() => _ChildMainPageState();
}

class _ChildMainPageState extends ConsumerState<ChildMainPage> {
  final PageController _missionPageController = PageController();
  Timer? _timer;
  int _currentPage = 0;

  // Account data
  AccountInfo? accountInfo;

  // Loan data
  LoanInfo? loanInfo;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
      if (_currentPage < mockMissions.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }

      _missionPageController.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeIn,
      );
    });

    // 거래 내역 데이터 로드
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(transactionHistoryProvider.notifier).fetchTransactionHistory();
    });
  }

  @override
  Widget build(BuildContext context) {
    final transactionState = ref.watch(transactionHistoryProvider);

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(top: 36, left: 36, right: 36),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: SmallVerticalCardWidget(
                      onTap: () {
                        context.push(AppRoutes.childRegisterAccount);
                      },
                      accountName: accountInfo?.accountName,
                      accountNumber: accountInfo?.accountNumber,
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        context.push(AppRoutes.childMainHistory);
                      },
                      child: AspectRatio(
                        aspectRatio: 148 / 216,
                        child: transactionState.when(
                          success: (data, isFallback, fromCache) =>
                              MonthlyAndExpenseCardWidget(
                            isParent: false,
                            recentTransactions: data.list.take(5).toList(),
                          ),
                          loading: () => const MonthlyAndExpenseCardWidget(
                            isParent: false,
                          ),
                          failure: (error, message) =>
                              const MonthlyAndExpenseCardWidget(
                            isParent: false,
                          ),
                          idle: () => const MonthlyAndExpenseCardWidget(
                            isParent: false,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (loanInfo != null)
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 36),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 36),
                    child: Text(
                      "강오리님은 빌리기중입니다 남은 기간은 D-${loanInfo!.remainingDays}일 입니다",
                      style: AppFonts.thinbasic,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 36),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          "빌린금액",
                          style: AppFonts.titleLarge,
                        ),
                        const SizedBox(
                          width: 16,
                        ),
                        Text(
                          loanInfo!.formattedLoanAmount,
                          style: AppFonts.titleLarge,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: (36)),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 36),
                  Text(
                    "미션",
                    style: AppFonts.titleMedium,
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  SizedBox(
                    height: 190, // 그림자를 위해 높이 살짝 추가
                    child: PageView.builder(
                      clipBehavior: Clip.none, // 그림자가 잘리지 않도록 설정
                      controller: _missionPageController,
                      itemCount: mockMissions.length,
                      itemBuilder: (context, index) {
                        final missionData = mockMissions[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8.0,
                          ), // 카드 간 여백
                          child: MissionListItem(
                            mission: MissionModel(
                              missionUuid: "mission-$index", // 임시 UUID
                              missionTitle: missionData['title'] as String,
                              missionDesc: missionData['description'] as String,
                              reward: missionData['reward'] as int,
                              startDay: DateTime.now(), // Mock 데이터에 없으므로 임시값 사용
                              endDay: DateTime.now()
                                  .add(const Duration(days: 7)), // 임시값
                              missionStatus: IN_PROGRESS.start,
                            ),
                            onTap: () {
                              // TODO: 미션 상세 페이지로 이동 또는 팝업 표시
                            },
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Center(
                    // GestureDetector를 Center 위젯으로 감싸서 가운데 정렬합니다.
                    child: GestureDetector(
                      onTap: () {
                        context.push(AppRoutes.characterDisplay);
                      },
                      child: CustomContainer(
                        height: 94,
                        width: 320,
                        borderRadius: 16,
                        // borderRadius가 적용되도록 clipBehavior 추가
                        clipBehavior: Clip.antiAlias,
                        child: Stack(
                          fit: StackFit
                              .expand, // Stack의 자식들이 CustomContainer를 꽉 채우도록 설정
                          children: [
                            // 1. 배경 이미지
                            Image.asset(
                              "assets/images/background.png",
                              fit: BoxFit.cover,
                            ),
                            // 2. 검은색 반투명 오버레이
                            Container(
                              color: Colors.black.withOpacity(0.4),
                            ),
                            // 3. 텍스트
                            Center(
                              child: Text(
                                "키덕이는 지금 . . .",
                                style: AppFonts.titleMedium
                                    .copyWith(color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // SliverToBoxAdapter(child: CharacterDisplay()),
          // const SliverToBoxAdapter(child: SizedBox(height: 36)),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _missionPageController.dispose();
    super.dispose();
  }
}
