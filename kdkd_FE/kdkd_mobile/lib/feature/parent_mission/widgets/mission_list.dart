import 'package:flutter/material.dart';
import 'package:kdkd_mobile/feature/child_mission/widgets/mission_list_item.dart';

import '../models/mission_model.dart';

class MissionList extends StatelessWidget {
  final List<Mission> missions;
  final Function(Mission) onItemTap;

  const MissionList({super.key, required this.missions, required this.onItemTap});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 36.0, vertical: 24.0),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final mission = missions[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: MissionListItem(
                mission: {
                  'creator': '강엄마',
                  'dateRange': '8월 5일 09:00 ~ 9월 5일 11:59',
                  'dDay': 'D-7',
                  'title': '지난달 보다 군것질 소비 줄이기',
                  'description': '우리 딸, 지난달보다 잘했어 👍 \n이번 달엔 조금만 더 줄여보자~ \n엄마가 항상 응원해 💖',
                  'reward': 5000,
                },
                //! TODO 팝업 하기 ( mission model로 변경)
                onTap: () {},
              ),
            );
          },
          childCount: missions.length,
        ),
      ),
    );
  }
}
