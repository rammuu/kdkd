import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import './mission_list_item.dart';

class MissionList extends StatelessWidget {
  final Function(Map<String, dynamic>) onItemTap;

  const MissionList({super.key, required this.onItemTap});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 36),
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
