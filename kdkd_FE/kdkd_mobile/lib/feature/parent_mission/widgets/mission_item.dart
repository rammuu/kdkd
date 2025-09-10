import 'package:flutter/material.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';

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
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: boxColor,
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 16),
        child: Text(
          missionName,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
