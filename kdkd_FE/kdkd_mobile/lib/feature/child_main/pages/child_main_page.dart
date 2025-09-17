import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kdkd_mobile/common/container/custom_container.dart';
import 'package:kdkd_mobile/core/theme/fonts.dart';
import 'package:kdkd_mobile/feature/child_mission/models/misson_model.dart';
import 'package:kdkd_mobile/feature/child_mission/widgets/mission_list_item.dart';
import 'package:kdkd_mobile/feature/parent_main/widgets/monthly_and_expense_card_widget.dart';
import 'package:kdkd_mobile/feature/parent_main/widgets/parent_card_widget.dart';
import 'package:kdkd_mobile/routes/app_routes.dart';

class ChildMainPage extends StatefulWidget {
  const ChildMainPage({super.key});

  @override
  State<ChildMainPage> createState() => _ChildMainPageState();
}

class _ChildMainPageState extends State<ChildMainPage> {
  final PageController _missionPageController = PageController();
  Timer? _timer;
  int _currentPage = 0;

  // Mock data for missions
  final List<Map<String, dynamic>> _missions = [
    {
      'creator': '강엄마',
      'dateRange': '8월 5일 09:00 ~ 9월 5일 11:59',
      'dDay': 'D-7',
      'title': '지난달 보다 군것질 소비 줄이기',
      'description': '우리 딸, 지난달보다 잘했어 👍 \n이번 달엔 조금만 더 줄여보자~ \n엄마가 항상 응원해 💖',
      'reward': 5000,
    },
    {
      'creator': '강아빠',
      'dateRange': '9월 1일 00:00 ~ 9월 7일 23:59',
      'dDay': 'D-1',
      'title': '방 청소하기',
      'description': '주말에 방 한번 깔끔하게 청소하자!',
      'reward': 3000,
    },
    {
      'creator': '강엄마',
      'dateRange': '9월 10일 07:00 ~ 9월 20일 21:00',
      'dDay': 'D-12',
      'title': '아침 운동 3번 하기',
      'description': '이번엔 규칙적으로 아침 운동 도전! 💪\n몸도 마음도 건강해질 거야~',
      'reward': 4000,
    },
    {
      'creator': '강아빠',
      'dateRange': '9월 15일 00:00 ~ 9월 30일 23:59',
      'dDay': 'D-17',
      'title': '독서 2권 완독하기',
      'description': '책 읽는 습관을 기르자 📚\n끝까지 다 읽으면 아빠가 맛있는 거 사줄게!',
      'reward': 6000,
    },
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
      if (_currentPage < _missions.length - 1) {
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
  }

  @override
  Widget build(BuildContext context) {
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
                        // 카드 정보가 없을 때
                        context.push(AppRoutes.childRegisterAccount);
                      },
                      accountName: "자녀 이름",
                      accountNumber: "1234567-01-12345",
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: AspectRatio(
                      aspectRatio: 148 / 216,
                      child: MonthlyAndExpenseCardWidget(
                        isParent: false,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 36),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 36),
                  child: Text(
                    "강오리님은 빌리기중입니다 남은 기간은 D-30일 입니다",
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
                        "150,000원",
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
                      itemCount: _missions.length,
                      itemBuilder: (context, index) {
                        final missionData = _missions[index];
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
