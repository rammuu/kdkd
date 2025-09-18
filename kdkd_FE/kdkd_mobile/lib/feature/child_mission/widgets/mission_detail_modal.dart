import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/core/theme/fonts.dart';
import 'package:kdkd_mobile/feature/parent_mission/models/mission_model.dart';

class MissionDetailModal extends StatelessWidget {
  final MissionModel mission;

  const MissionDetailModal({super.key, required this.mission});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              '부모님',
              style: AppFonts.labelSmall.copyWith(
                color: AppColors.primary,
              ),
            ),
            Text('의 미션', style: AppFonts.labelSmall),
            const SizedBox(width: 8),
            // Text(
            //   DateFormatter.range(mission.startDay, mission.endDay),
            //   style: AppFonts.labelSmall.copyWith(
            //     color: AppColors.grayMedium,
            //     fontWeight: FontWeight.w500,
            //   ),
            // ),
            // const Spacer(),
            // Text(
            //   DateFormatter.dDay(mission.endDay),
            //   style: AppFonts.labelSmall.copyWith(
            //     color: AppColors.black,
            //     fontWeight: FontWeight.w600,
            //   ),
            // ),
          ],
        ),
        const SizedBox(height: 6),
        // Text(
        //   mission.missionTitle,
        //   style: AppFonts.titleSmall.copyWith(
        //     fontWeight: FontWeight.w700,
        //   ),
        // ),
        const SizedBox(height: 12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // Expanded(
            //   child: Text(
            //     mission.missionDesc,
            //     style: AppFonts.labelSmall.copyWith(
            //       fontWeight: FontWeight.w500,
            //     ),
            //   ),
            // ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppColors.mint,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    '성공보상',
                    style: AppFonts.labelSmall.copyWith(
                      color: AppColors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text('+ ${mission.reward}원', style: AppFonts.headlineMedium.copyWith(color: AppColors.primary)),
              ],
            ),
          ],
        ),
        const SizedBox(
          height: 24,
        ),
        SelectPictureWidget(),
      ],
    );
  }
}

class SelectPictureWidget extends StatelessWidget {
  const SelectPictureWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(
              color: AppColors.primary,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: SvgPicture.asset(
            'assets/svgs/camera.svg',
            width: 32,
            height: 32,
          ),
        ),
        const SizedBox(
          width: 16,
        ),
        Text(
          '사진을 추가해보세요',
          style: AppFonts.bodyMedium,
        ),
      ],
    );
  }
}
