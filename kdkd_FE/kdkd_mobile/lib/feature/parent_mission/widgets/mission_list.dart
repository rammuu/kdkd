import 'package:flutter/material.dart';
import 'package:kdkd_mobile/feature/child_mission/models/misson_model.dart';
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
            return Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: MissionListItem(
                mission: MissionModel(
                  missionUuid: "mission-004",
                  missionTitle: "책 10쪽 읽기",
                  missionDesc: "오늘 자기 전까지 책 10쪽 읽기",
                  startDay: DateTime(2025, 9, 10),
                  endDay: DateTime(2025, 9, 10),
                  reward: 2000,
                  missionStatus: IN_PROGRESS.start,
                ),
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
