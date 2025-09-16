import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kdkd_mobile/common/data_format/date_format.dart';
import 'package:kdkd_mobile/common/modal/custom_popup_modal.dart';
import 'package:kdkd_mobile/common/state/ui_state.dart';
import 'package:kdkd_mobile/feature/child_mission/models/misson_model.dart';
import 'package:kdkd_mobile/feature/child_mission/provider/mission_provider.dart';
import 'package:kdkd_mobile/feature/child_mission/widgets/mission_detail_modal.dart';

import '../widgets/featured_mission_card.dart';
import '../widgets/mission_filter_section.dart';
import '../widgets/mission_list.dart';

class ChildMissionPage extends ConsumerStatefulWidget {
  const ChildMissionPage({super.key});

  @override
  ConsumerState<ChildMissionPage> createState() => _ChildMissionPageState();
}

class _ChildMissionPageState extends ConsumerState<ChildMissionPage> {
  int _selectedFilterIndex = 0; // 0: 진행중, 1: 완료

  void _handleMissionTap(MissionModel mission) {
    final missionDetails = {
      'creator': '부모님',
      'dateRange': DateFormatter.range(mission.startDay, mission.endDay),
      'dDay': DateFormatter.dDay(mission.endDay),
      'title': mission.missionTitle,
      'description': mission.missionDesc,
      'reward': mission.reward,
    };

    CustomPopupModal.show(
      context: context,
      child: MissionDetailModal(mission: missionDetails),
      confirmText: '완료',
      onConfirm: () {
        ref.read(missionProvider.notifier).completeMission(mission.missionUuid);
        Navigator.pop(context);
      },
    );
  }

  void _handleFeatureMissionTap(MissionModel mission) {
    final missionDetails = {
      'creator': '부모님',
      'dateRange': DateFormatter.range(mission.startDay, mission.endDay),
      'dDay': DateFormatter.dDay(mission.endDay),
      'title': mission.missionTitle,
      'description': mission.missionDesc,
      'reward': mission.reward,
    };

    CustomPopupModal.show(
      context: context,
      child: MissionDetailModal(mission: missionDetails),
      confirmText: '완료',
      onConfirm: () {
        ref.read(missionProvider.notifier).completeMission(mission.missionUuid);
        Navigator.pop(context);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final UiState<List<MissionModel>> missionsState = ref.watch(missionProvider);

    return missionsState.when(
      idle: () => const Center(child: CircularProgressIndicator()),
      loading: () => const Center(child: CircularProgressIndicator()),
      success: (data, isRefreshing, isIdle) {
        final List<MissionModel> filteredMissions = data.where((m) {
          final isCompleted = m.missionStatus == IN_PROGRESS.completed;
          return _selectedFilterIndex == 0 ? !isCompleted : isCompleted;
        }).toList();

        final MissionModel featureMission = data.reduce(
          (curr, next) => curr.reward >= next.reward ? curr : next,
        );

        return CustomScrollView(
          slivers: [
            FeaturedMissionCard(featureMission: featureMission, onTap: _handleFeatureMissionTap),
            MissionFilterSection(
              selectedIndex: _selectedFilterIndex,
              onSelect: (index) {
                setState(() {
                  _selectedFilterIndex = index;
                });
              },
            ),
            MissionList(missions: filteredMissions, onItemTap: _handleMissionTap),
          ],
        );
      },
      failure: (e, m) => Center(
        child: Text('데이터 불러오기를 실패했습니다. $m'),
      ),
    );
  }
}
