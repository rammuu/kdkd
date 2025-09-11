import 'package:flutter/material.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/core/theme/fonts.dart';

class ChildMissionPage extends StatelessWidget {
  const ChildMissionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 170,
          pinned: true,
          flexibleSpace: FlexibleSpaceBar(
            background: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    width: 1,
                    color: AppColors.grayBorder,
                  ),
                ),
                image: DecorationImage(
                  image: AssetImage('assets/images/mission_bg.png'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 왼쪽 텍스트 영역
                  Expanded(
                    flex: 6,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(33),
                            color: AppColors.yellow,
                          ),
                          child: Text(
                            "NEW",
                            style: AppFonts.labelMedium.copyWith(
                              color: AppColors.redError,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '9월 5일 09:00 ~ 9월 5일 11:59',
                          style: AppFonts.labelSmall.copyWith(fontWeight: FontWeight.w500),
                        ),
                        Text(
                          '집안일 아르바이트',
                          style: AppFonts.titleLarge,
                        ),
                        Text(
                          '오리야 설거지 좀 부탁할게~ 사랑해 우리딸\n주말에 맛있는거 먹으러 가자 ㅎㅎ',
                          style: AppFonts.labelSmall.copyWith(fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                  // 오른쪽 보상 금액
                  Expanded(
                    flex: 4,
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        "+5000원",
                        style: AppFonts.labelLarge,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(0),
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
      ],
    );
  }
}
