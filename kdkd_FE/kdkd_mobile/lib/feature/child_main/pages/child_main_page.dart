import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kdkd_mobile/core/theme/fonts.dart';
import 'package:kdkd_mobile/feature/child_main/widgets/character_display.dart';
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
            padding: const EdgeInsets.all(36),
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
                  MissionListItem(
                    mission: {
                      'creator': '강엄마',
                      'dateRange': '8월 5일 09:00 ~ 9월 5일 11:59',
                      'dDay': 'D-7',
                      'title': '지난달 보다 군것질 소비 줄이기',
                      'description': '우리 딸, 지난달보다 잘했어 👍 \n이번 달엔 조금만 더 줄여보자~ \n엄마가 항상 응원해 💖',
                      'reward': 5000,
                    },
                    onTap: () {},
                  ),
                  MissionListItem(
                    mission: {
                      'creator': '강엄마',
                      'dateRange': '8월 5일 09:00 ~ 9월 5일 11:59',
                      'dDay': 'D-7',
                      'title': '지난달 보다 군것질 소비 줄이기',
                      'description': '우리 딸, 지난달보다 잘했어 👍 \n이번 달엔 조금만 더 줄여보자~ \n엄마가 항상 응원해 💖',
                      'reward': 5000,
                    },
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(child: CharacterDisplay()),
          const SliverToBoxAdapter(child: SizedBox(height: 36)),
        ],
      ),
    );
  }
}
