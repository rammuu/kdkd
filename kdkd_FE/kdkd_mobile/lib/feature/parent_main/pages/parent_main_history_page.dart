import 'package:flutter/material.dart';
import 'package:kdkd_mobile/common/appbar/custom_app_bar.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';

class ParentMainHistoryPage extends StatelessWidget {
  const ParentMainHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final transactions = [
      {
        "date": DateTime(2025, 9, 4),
        "items": [
          {"title": "스타벅스", "amount": "-5,000원"},
          {"title": "엄마", "amount": "+200,000원"},
        ],
      },
      {
        "date": DateTime(2025, 9, 5),
        "items": [
          {"title": "올리브영", "amount": "-14,000원"},
          {"title": "강아빠", "amount": "+150,000원"},
        ],
      },
      {
        "date": DateTime(2025, 9, 6),
        "items": [
          {"title": "올리브영", "amount": "-14,000원"},
          {"title": "강아빠", "amount": "+150,000원"},
        ],
      },
      {
        "date": DateTime(2025, 9, 7),
        "items": [
          {"title": "올리브영", "amount": "-14,000원"},
          {"title": "강아빠", "amount": "+150,000원"},
        ],
      },
      {
        "date": DateTime(2025, 9, 8),
        "items": [
          {"title": "올리브영", "amount": "-14,000원"},
          {"title": "강아빠", "amount": "+150,000원"},
        ],
      },
      {
        "date": DateTime(2025, 9, 9),
        "items": <Map<String, String>>[],
      },
      {
        "date": DateTime(2025, 9, 10),
        "items": [
          {"title": "올리브영", "amount": "-14,000원"},
          {"title": "강아빠", "amount": "+150,000원"},
        ],
      },
    ];

    return Scaffold(
      appBar: CustomAppBar(title: "거래내역", useBackspace: true),
      body: CustomScrollView(
        slivers: [
          // ✅ 항상 고정 (공통 SliverAppBar)
          SliverAppBar(
            toolbarHeight: 183.4,
            pinned: true,
            flexibleSpace: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 36,
                vertical: 20,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    const Color(0xFFAEFFDC).withOpacity(0.1),
                    const Color(0xFF9B6BFF).withOpacity(0.1),
                  ],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),
                  const Text(
                    "2025년 9월",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: transactions.map((e) {
                      final date = e["date"] as DateTime;
                      final items = e["items"] as List<Map<String, String>>;

                      // 요일 구하기 (월~일)
                      const weekdays = ["월", "화", "수", "목", "금", "토", "일"];
                      final weekday = weekdays[date.weekday - 1];

                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Column(
                          children: [
                            Text(
                              '${date.day}\n$weekday',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                height: 1.4,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "${items.length}건",
                              style: const TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(6),
              child: Container(
                height: 4,
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF6C4CAF).withOpacity(0.3),
                      blurRadius: 11.8,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ✅ 섹션 헤더
          SliverToBoxAdapter(
            child: const SizedBox(height: 20),
          ),
          SliverToBoxAdapter(
            child: Container(
              color: AppColors.white,
              padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "지급 내역",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
          ),

          // ✅ 거래내역이 없을 때
          if (transactions.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: Container(
                color: AppColors.white,
                child: const Center(
                  child: Text(
                    "소비 내역이 없어요",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),
            )
          else
            // ✅ 거래내역 있을 때
            SliverFillRemaining(
              hasScrollBody: true, // 리스트가 길면 스크롤, 짧으면 남은 공간 채움
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 36),
                color: AppColors.white,
                child: ListView.separated(
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: transactions.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 36),
                  itemBuilder: (context, index) {
                    final tx = transactions[index];
                    final date = tx["date"] as DateTime;
                    final items = tx["items"] as List<Map<String, String>>;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ✅ 날짜 헤더
                        Text(
                          "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}",
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 8),

                        // ✅ 해당 날짜 거래내역 리스트
                        ...items.map((item) {
                          return Container(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  color: AppColors.graySoft,
                                  width: .5,
                                ),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  item["title"] ?? "",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                    letterSpacing: -.5,
                                  ),
                                ),
                                Text(
                                  item["amount"] ?? "",
                                  style: TextStyle(
                                    color: (item["amount"] ?? "").startsWith('-')
                                        ? AppColors.grayMedium
                                        : AppColors.primary,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                    letterSpacing: -.5,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                      ],
                    );
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }
}
