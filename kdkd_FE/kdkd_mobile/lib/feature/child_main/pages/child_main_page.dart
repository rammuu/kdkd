import 'package:flutter/material.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/core/theme/fonts.dart';
import 'package:kdkd_mobile/feature/child_main/widgets/character_display.dart';
import 'package:kdkd_mobile/feature/child_mission/widgets/mission_list_item.dart';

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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 36),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 36),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: _CardWidget()),
                      const SizedBox(width: 16),
                      SizedBox(
                        width: 150,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Container(
                              width: 150,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 15,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFF9B6BFF),
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF6C4CAF)
                                        .withOpacity(0.3),
                                    blurRadius: 11.8,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Text(
                                    '용돈',
                                    style: AppFonts.bodyLarge.copyWith(
                                      color: AppColors.white,
                                    ),
                                  ),
                                  const Text(
                                    '10,000원',
                                    style: TextStyle(
                                      fontFamily: 'Pretendard',
                                      fontWeight: FontWeight.w700,
                                      fontSize: 20,
                                      color: Colors.white,
                                      height: 0.7,
                                    ),
                                    textAlign: TextAlign.end,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16),
                            Container(
                              width: 149,
                              height: 132,
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF6C4CAF)
                                        .withOpacity(0.3),
                                    blurRadius: 11.8,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: const Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '최근 지출',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 16,
                                      color: Color(0xFF9B6BFF),
                                    ),
                                  ),
                                  SizedBox(height: 30),
                                  Center(
                                    child: Text(
                                      '소비내역이 없습니다',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 14,
                                        color: Color(0xFFAFAFAF),
                                        letterSpacing: -0.56,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                // const SizedBox(height: 24),
                // Padding(
                //   padding: const EdgeInsets.symmetric(horizontal: 36),
                //   child: Row(
                //     mainAxisAlignment: MainAxisAlignment.end,
                //     children: [
                //       ,
                //     ],
                //   ),
                // ),
                const SizedBox(height: 72),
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
                      'description':
                          '우리 딸, 지난달보다 잘했어 👍 \n이번 달엔 조금만 더 줄여보자~ \n엄마가 항상 응원해 💖',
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
                      'description':
                          '우리 딸, 지난달보다 잘했어 👍 \n이번 달엔 조금만 더 줄여보자~ \n엄마가 항상 응원해 💖',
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

class _CardWidget extends StatelessWidget {
  const _CardWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AspectRatio(
        aspectRatio: 282 / 413,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xffFFD93D),
                Color(0xff3DDC97),
              ],
            ),
          ),
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '자녀 이름',
                      style: AppFonts.headlineLarge,
                    ),
                    Text(
                      '0000000-00-00000',
                      style: AppFonts.bodySmall,
                    ),
                  ],
                ),
              ),
              Positioned(
                right: -10,
                bottom: -70,
                width: 188,
                child: Image.asset('assets/images/kids_duck.png'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
