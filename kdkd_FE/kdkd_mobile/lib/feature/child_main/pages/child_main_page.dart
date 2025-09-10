import 'package:flutter/material.dart';
import 'package:kdkd_mobile/common/appbar/custom_app_bar.dart';
import 'package:kdkd_mobile/common/card/custom_card.dart';
import 'package:kdkd_mobile/common/default_layout.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';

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

    return Scaffold(
      appBar: const CustomAppBar(
        isLogo: true,
        actionType: AppBarActionType.notification,
      ),
      body: SafeArea(
        child: DefaultLayout(
          child: Padding(
            padding: const EdgeInsets.only(top: 26.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _RenderCardStack(
                  stackHeight: stackHeight,
                  savingsAccounts: savingsAccounts,
                  onCardSwiped: _onCardSwiped,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RenderCardStack extends StatelessWidget {
  const _RenderCardStack({
    required this.stackHeight,
    required this.savingsAccounts,
    required this.onCardSwiped,
  });

  final double stackHeight;
  final List<Map<String, dynamic>> savingsAccounts;
  final VoidCallback onCardSwiped;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onVerticalDragEnd: (details) {
        // 위로 스와이프하는 동작을 감지 (velocity가 음수)
        if (details.primaryVelocity! < -500) {
          onCardSwiped();
        }
      },
      child: SizedBox(
        height: stackHeight, // 계산된 높이를 Stack에 적용
        child: Stack(
          children: List.generate(savingsAccounts.length, (index) {
            final account = savingsAccounts[index];

            return AnimatedPositioned(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              key: ValueKey(account['accountNumber']),
              top: (index * 16.0),
              left: 0,
              right: 0,
              child: CustomCard(
                accountName: account["accountName"]!,
                accountNumber: account["accountNumber"]!,
                balance: account["balance"]!,
                characterImagePath:
                    (account["characterImagePath"] as String).isEmpty
                        ? null
                        : account["characterImagePath"],
                color: account["color"],
              ),
            );
          }).reversed.toList(),
        ),
      ),
    );
  }
}
