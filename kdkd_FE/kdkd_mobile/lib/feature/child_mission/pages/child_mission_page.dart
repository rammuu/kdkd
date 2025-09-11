import 'package:flutter/material.dart';
import '../widgets/featured_mission_card.dart';
import '../widgets/mission_filter_section.dart';
import '../widgets/mission_list.dart';

class ChildMissionPage extends StatefulWidget {
  const ChildMissionPage({super.key});

  @override
  State<ChildMissionPage> createState() => _ChildMissionPageState();
}

class _ChildMissionPageState extends State<ChildMissionPage> {
  int _selectedFilterIndex = 0; // 0: 진행중, 1: 완료

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const FeaturedMissionCard(),
        MissionFilterSection(
          selectedIndex: _selectedFilterIndex,
          onSelect: (index) {
            setState(() {
              _selectedFilterIndex = index;
            });
          },
        ),
        const MissionList(),
      ],
    );
  }
}