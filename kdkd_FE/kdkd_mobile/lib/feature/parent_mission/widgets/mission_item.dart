import 'package:flutter/material.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/feature/child_mission/widgets/mission_list_item.dart';

import '../models/mission_model.dart';

class MissionItem extends StatelessWidget {
  const MissionItem({
    super.key,
    required this.missionName,
    required this.missionStatus,
    required this.onTap,
  });

  final String missionName;
  final MissionStatus missionStatus;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color boxColor;

    if (missionStatus == MissionStatus.achieve) {
      boxColor = AppColors.mint.withOpacity(.5);
    } else {
      boxColor = const Color(0xff939393).withOpacity(.5);
    }

    return GestureDetector(
      onTap: onTap,
      child: MissionListItem(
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
    );
  }
}
