// import 'package:flutter/material.dart';
// import 'package:kdkd_mobile/core/theme/colors.dart';
// import 'package:kdkd_mobile/feature/child_mission/models/misson_model.dart';
// import 'package:kdkd_mobile/feature/child_mission/widgets/mission_list_item.dart';

// import '../models/mission_model.dart';

// class MissionItem extends StatelessWidget {
//   const MissionItem({
//     super.key,
//     required this.missionName,
//     required this.missionStatus,
//     required this.onTap,
//   });

//   final String missionName;
//   final MissionStatus missionStatus;
//   final VoidCallback onTap;

//   @override
//   Widget build(BuildContext context) {
//     final Color boxColor;

//     if (missionStatus == MissionStatus.achieve) {
//       boxColor = AppColors.mint.withOpacity(.5);
//     } else {
//       boxColor = const Color(0xff939393).withOpacity(.5);
//     }

//     return GestureDetector(
//       onTap: onTap,
//       child: MissionListItem(
//         mission: MissionModel(
//           missionUuid: "mission-004",
//           missionTitle: "책 10쪽 읽기",
//           missionDesc: "오늘 자기 전까지 책 10쪽 읽기",
//           startDay: DateTime(2025, 9, 10),
//           endDay: DateTime(2025, 9, 10),
//           reward: 2000,
//           missionStatus: IN_PROGRESS.start,
//         ),
//         onTap: () {},
//       ),
//     );
//   }
// }
