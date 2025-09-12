import 'package:flutter/material.dart';
import 'package:kdkd_mobile/common/modal/custom_popup_modal.dart';
import 'package:kdkd_mobile/feature/child_mission/widgets/mission_detail_modal.dart';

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

  void _handleMissionTap(Map<String, dynamic> mission) {
    CustomPopupModal.show(
      context: context,
      child: MissionDetailModal(mission: mission),
      confirmText: '완료',
      onConfirm: () {
        // TODO: Implement mission completion logic
        Navigator.pop(context);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // TODO: Filter missions based on _selectedFilterIndex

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
        MissionList(onItemTap: _handleMissionTap),
      ],
    );
  }
}
