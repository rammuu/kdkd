import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';

import '../models/mission_model.dart';

class MissionDetailPopup extends StatelessWidget {
  final Mission mission;

  const MissionDetailPopup({super.key, required this.mission});

  @override
  Widget build(BuildContext context) {
    final formattedStartDate = DateFormat('M월 d일 HH:mm', 'ko_KR').format(mission.startDate);
    final formattedEndDate = DateFormat('M월 d일 HH:mm', 'ko_KR').format(mission.endDate);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                mission.title,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, letterSpacing: -1),
              ),
              Text(
                '+${mission.reward.toString()}원',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, letterSpacing: -1),
              ),
            ],
          ),
          SizedBox(
            height: 16,
          ),
          Text(
            '$formattedStartDate ~ $formattedEndDate',
            style: TextStyle(color: AppColors.grayText, fontSize: 14, fontWeight: FontWeight.w500, letterSpacing: -.5),
          ),
          SizedBox(
            height: 24,
          ),
          Text(
            mission.description,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, letterSpacing: -1),
          ),
        ],
      ),
    );
  }
}
