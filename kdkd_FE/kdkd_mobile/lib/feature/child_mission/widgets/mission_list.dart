import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import './mission_list_item.dart';

class MissionList extends StatelessWidget {
  const MissionList({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.all(16.0),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            return MissionListItem(mission: missions[index]);
          },
          childCount: missions.length,
        ),
      ),
    );
  }
}
