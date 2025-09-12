import 'package:flutter/material.dart';
import 'package:kdkd_mobile/common/default_layout.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/core/theme/fonts.dart';
import 'package:kdkd_mobile/feature/child_main/widgets/character_display.dart';
import 'package:kdkd_mobile/feature/child_main/widgets/mission_card.dart';
import 'package:kdkd_mobile/feature/child_main/widgets/render_card_stack.dart';
import 'package:kdkd_mobile/feature/parent_collection/widgets/collection_box.dart';

class ChildMainPage extends StatefulWidget {
  const ChildMainPage({super.key});

  @override
  State<ChildMainPage> createState() => _ChildMainPageState();
}

class _ChildMainPageState extends State<ChildMainPage> {
  // !TODO: 이 데이터는 Provider, Riverpod 등 전역 상태 관리로 대체.
  late List<Map<String, dynamic>> savingsAccounts;

  @override
  void initState() {
    super.initState();

    // 카드에 순환 적용할 색상 리스트
    final cardColors = [AppColors.primary, AppColors.mint, AppColors.yellow];

    // !TODO: 이 데이터는 Provider, Riverpod 등 전역 상태 관리로 대체.
    List<Map<String, dynamic>> initialAccounts = [
      {
        "accountName": "강오리",
        "accountNumber": "12345-3232345-21",
        "balance": "150,000원",
        "characterImagePath": "assets/images/kids_duck.png",
      },
      {
        "accountName": "여행가자",
        "accountNumber": "12345-3232345-22",
        "balance": "50,000원",
        "characterImagePath": "",
      },
      {
        "accountName": "갤럭시 버즈 모으기 통장",
        "accountNumber": "12345-3232345-23",
        "balance": "10,000원",
        "characterImagePath": "",
      },
      {
        "accountName": "엄마 생일선물",
        "accountNumber": "12345-3232345-24",
        "balance": "300,000원",
        "characterImagePath": "",
      },
      {
        "accountName": "목돈 통장",
        "accountNumber": "12345-3232345-25",
        "balance": "70,000원",
        "characterImagePath": "",
      },
    ];

    // 각 계정 데이터에 고유한 색상을 부여합니다.
    savingsAccounts = List.generate(initialAccounts.length, (index) {
      final account = initialAccounts[index];
      account['color'] = cardColors[index % cardColors.length];
      return account;
    });
  }

  void _onCardSwiped() {
    if (savingsAccounts.length <= 1) return;

    setState(() {
      // 맨 위 카드를 리스트의 맨 뒤로 보냅니다.
      final topCard = savingsAccounts.removeAt(0);
      savingsAccounts.add(topCard);
    });
  }

  @override
  Widget build(BuildContext context) {
    // CustomCard의 너비 계산 (DefaultLayout의 좌우 패딩 36px 고려)
    final screenWidth = MediaQuery.of(context).size.width;
    final cardHorizontalPadding = 36.0;
    final cardWidth = screenWidth - (2 * cardHorizontalPadding);

    // CustomCard의 높이 계산 (16:9 비율)
    final cardHeight = cardWidth * (9 / 16);

    // Stack이 차지할 총 높이 계산 (첫 번째 카드 높이 + 나머지 카드들의 중첩 간격)
    final stackHeight = cardHeight + (savingsAccounts.length - 1) * 16.0;

    return SafeArea(
      child: DefaultLayout(
        child: Padding(
          padding: const EdgeInsets.only(top: 26.0),
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RenderCardStack(
                      stackHeight: stackHeight,
                      savingsAccounts: savingsAccounts,
                      onCardSwiped: _onCardSwiped,
                    ),
                    SizedBox(height: 36),
                    Text(
                      "강오리님은 빌리기중입니다 남은 기간은 D-30일 입니다",
                      style: AppFonts.thinbasic,
                    ),
                    SizedBox(
                      height: 7,
                    ),
                    Row(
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
                  ],
                ),
              ),
              CollectionBox(),
              SliverToBoxAdapter(child: const SizedBox(height: 24)),
              SliverToBoxAdapter(child: CharacterDisplay()),
              const SliverToBoxAdapter(child: SizedBox(height: 36)),
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "오늘의 미션",
                      style: AppFonts.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    const MissionCard(
                      title: "심부름 다녀오기",
                      description: "엄마가 부탁한 두부 사오기",
                      date: "오늘까지",
                      imagePath: "assets/images/kids_duck.png",
                    ),
                    const SizedBox(height: 12),
                    const MissionCard(
                      title: "숙제하기",
                      description: "수학 익힘책 20쪽까지 풀기",
                      date: "오늘까지",
                      imagePath: "assets/images/kids_duck.png",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
