import 'package:flutter/material.dart';
import 'package:kdkd_mobile/feature/parent_mission/models/mission_model.dart';

import './mission_list_item.dart';

class MissionList extends StatelessWidget {
  final Function(MissionModel) onItemTap;
  final List<MissionModel> missions;

  const MissionList({super.key, required this.onItemTap, required this.missions});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.only(bottom: 16.0, left: 36, right: 36),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            return MissionListItem(
              mission: missions[index],
              onTap: () => onItemTap(missions[index]),
            );
          },
          childCount: missions.length,
        ),
      ),
    );
  }
}
