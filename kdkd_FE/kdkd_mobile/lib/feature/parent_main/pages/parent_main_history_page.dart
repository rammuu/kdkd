import 'package:flutter/material.dart';
import 'package:kdkd_mobile/common/appbar/custom_app_bar.dart';

class ParentMainHistoryPage extends StatelessWidget {
  const ParentMainHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    // 샘플 거래내역
    final transactions = [
      // {"title": "올리브영", "date": "2025-09-05", "amount": "-14,000원"},
      // {"title": "강아빠", "date": "2025-09-05", "amount": "+150,000원"},
      // {"title": "세븐일레븐", "date": "2025-09-05", "amount": "-1,000원"},
      // {"title": "버스비", "date": "2025-09-05", "amount": "-1,200원"},
      // {"title": "갤럭시 버즈 모으기", "date": "2025-09-05", "amount": "-10,000원"},
      // {"title": "세뱃돈", "date": "2025-09-04", "amount": "+200,000원"},
      // {"title": "올리브영", "date": "2025-09-04", "amount": "-14,000원"},
    ];

    return Scaffold(
      appBar: CustomAppBar(title: "거래내역", useBackspace: true),
      body: CustomScrollView(
        slivers: [
          // 상단 고정 AppBar (달력, 요일 선택 영역)
          SliverAppBar(
            toolbarHeight: 183.4,
            pinned: true,
            flexibleSpace: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [const Color(0xFFAEFFDC).withOpacity(0.1), const Color(0xFF9B6BFF).withOpacity(0.1)],
                ),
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
          

          // 거래내역 리스트
          transactions.isEmpty
              ? SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Text("거래 내역이 없습니다.", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                        SizedBox(height: 8),
                        Text(
                          "자녀가 용돈을 받으면 거래 내역이 표시됩니다.",
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                )
              : SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('소비 내역', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),

                        const SizedBox(height: 12),

                        // 거래내역 반복 렌더링
                        ...transactions.map((tx) {
                          final isMinus = tx["amount"]!.startsWith("-");
                          return Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  // 거래명
                                  Text(
                                    tx["title"]!,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black,
                                      letterSpacing: -1,
                                    ),
                                  ),
                                  // 금액
                                  Text(
                                    tx["amount"]!,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: isMinus ? const Color(0xFF848484) : const Color(0xFF9B6BFF),
                                      letterSpacing: -1,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              // 구분선
                              Container(height: 0.5, width: double.infinity, color: const Color(0xFFE0E0E0)),
                              const SizedBox(height: 12),
                            ],
                          );
                        }),
                      ],
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}
