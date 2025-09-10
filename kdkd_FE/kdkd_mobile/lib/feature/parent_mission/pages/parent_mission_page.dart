import 'package:flutter/material.dart';
import 'package:kdkd_mobile/common/modal/custom_bottom_modal.dart';
import 'package:kdkd_mobile/common/modal/custom_popup_modal.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/feature/parent_mission/widgets/mission_add_form.dart';
import 'package:kdkd_mobile/feature/parent_mission/widgets/mission_detail_popup.dart';

import '../data/mock_data.dart';
import '../models/mission_model.dart';
import '../widgets/mission_app_bar.dart';
import '../widgets/mission_list.dart';

class ParentMissionPage extends StatefulWidget {
  const ParentMissionPage({super.key});

  @override
  State<ParentMissionPage> createState() => _ParentMissionPageState();
}

class _ParentMissionPageState extends State<ParentMissionPage> {
  String? _selectedValue = 'child1';
  MissionFilterStatus _filterStatus = MissionFilterStatus.all;
  final List<bool> _isSelected = [true, false, false];

  // State for missions, initialized with mock data
  late List<Mission> _missions;

  @override
  void initState() {
    super.initState();
    _missions = List.from(mockMissions);
  }

  void _addMission(String title) {
    if (title.isNotEmpty && _selectedValue != null) {
      setState(() {
        _missions.add(
          Mission(
            id: 'm${DateTime.now().millisecondsSinceEpoch}',
            childId: _selectedValue!,
            title: title,
            description: '새로 추가된 미션입니다.', // Placeholder
            reward: 1000, // Placeholder
            startDate: DateTime.now(), // Placeholder
            endDate: DateTime.now().add(const Duration(days: 7)), // Placeholder
            status: MissionStatus.unAchieve,
          ),
        );
      });
    }
  }

  void _showAddMissionModal() {
    final TextEditingController controller = TextEditingController();
    CustomBottomModal.show(
      context: context,
      confirmText: '등록',
      onConfirm: () {
        _addMission(controller.text);
        Navigator.pop(context); // Close the bottom sheet
      },
      child: MissionAddForm(controller: controller),
    );
  }

  @override
  Widget build(BuildContext context) {
    var filteredMissions = _missions.where((m) => m.childId == _selectedValue).toList();

    if (_filterStatus == MissionFilterStatus.achieve) {
      filteredMissions = filteredMissions.where((m) => m.status == MissionStatus.achieve).toList();
    } else if (_filterStatus == MissionFilterStatus.unAchieve) {
      filteredMissions = filteredMissions.where((m) => m.status == MissionStatus.unAchieve).toList();
    }

    filteredMissions.sort((a, b) {
      if (a.status == b.status) return 0;
      if (a.status == MissionStatus.unAchieve) return -1;
      return 1;
    });

    return Stack(
      children: [
        CustomScrollView(
          slivers: [
            MissionAppBar(
              selectedChildId: _selectedValue,
              children: mockChildren,
              onChildChanged: (String? newValue) {
                setState(() {
                  _selectedValue = newValue;
                });
              },
              isFilterSelected: _isSelected,
              onFilterPressed: (int index) {
                setState(() {
                  for (int i = 0; i < _isSelected.length; i++) {
                    _isSelected[i] = i == index;
                  }
                  _filterStatus = MissionFilterStatus.values[index];
                });
              },
            ),
            MissionList(missions: filteredMissions, onItemTap: _handleMissionTap),
          ],
        ),
        Positioned(
          bottom: 36.0,
          right: 36.0,
          child: FloatingActionButton(
            onPressed: _showAddMissionModal,
            backgroundColor: AppColors.primary,
            child: const Icon(Icons.add, color: Colors.white),
          ),
        ),
      ],
    );
  }

  void _handleMissionTap(Mission mission) {
    if (mission.status == MissionStatus.achieve) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('이미 완료된 미션입니다.')),
      );
      return;
    }

    CustomPopupModal.show(
      context: context,
      child: MissionDetailPopup(mission: mission),
      confirmText: '성공',
      onConfirm: () {
        Navigator.pop(context);
      },
    );
  }
}
