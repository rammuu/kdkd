import 'package:flutter/material.dart';
import '../models/mission_model.dart';
import './mission_item.dart';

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
              child: MissionItem(
                missionName: mission.title,
                missionStatus: mission.status,
                onTap: () => onItemTap(mission),
              ),
            );
          },
          childCount: missions.length,
        ),
      ),
    );
  }
}
