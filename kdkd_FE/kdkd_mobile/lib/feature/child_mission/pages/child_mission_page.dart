import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kdkd_mobile/common/modal/custom_popup_modal.dart';
import 'package:kdkd_mobile/common/state/ui_state.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/feature/child_mission/provider/mission_provider.dart';
import 'package:kdkd_mobile/feature/child_mission/widgets/featured_mission_card.dart';
import 'package:kdkd_mobile/feature/child_mission/widgets/mission_detail_modal.dart';
import 'package:kdkd_mobile/feature/child_mission/widgets/mission_filter_section.dart';
import 'package:kdkd_mobile/feature/child_mission/widgets/mission_list.dart';
import 'package:kdkd_mobile/feature/parent_mission/models/mission_model.dart';

class ChildMissionPage extends ConsumerStatefulWidget {
  const ChildMissionPage({super.key});

  @override
  ConsumerState<ChildMissionPage> createState() => _ChildMissionPageState();
}

class _ChildMissionPageState extends ConsumerState<ChildMissionPage> {
  int _selectedFilterIndex = 0; // 0: 진행중, 1: 완료

  void _handleMissionTap(MissionModel mission) {
    CustomPopupModal.show(
      context: context,
      child: MissionDetailModal(mission: mission),
      buttonType: mission.missionStatus == MissionStatus.SUCCESS ? AppColors.mint : AppColors.redError,
      confirmText: mission.missionStatus == MissionStatus.IN_PROGRESS ? '완료' : "닫기",
      onConfirm: () {
        Navigator.pop(context);
      },
    );
  }

  void _handleFeatureMissionTap(MissionModel mission) {
    CustomPopupModal.show(
      context: context,
      child: MissionDetailModal(mission: mission),
      confirmText: '완료',
      onConfirm: () {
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
          final isCompleted = m.missionStatus == MissionStatus.SUCCESS;
          return _selectedFilterIndex == 0 ? !isCompleted : isCompleted;
        }).toList();

        final List<MissionModel> inProgressMissions = data
            .where(
              (m) => m.missionStatus == MissionStatus.IN_PROGRESS,
            )
            .toList();

        final MissionModel? featureMission = inProgressMissions.isNotEmpty
            ? inProgressMissions.reduce(
                (curr, next) => curr.reward >= next.reward ? curr : next,
              )
            : null;

        return Column(
          children: [
            if (featureMission != null) ...[
              FeaturedMissionCard(featureMission: featureMission, onTap: _handleFeatureMissionTap),
            ],
            SizedBox(
              height: 16,
            ),
            MissionFilterSection(
              selectedIndex: _selectedFilterIndex,
              onSelect: (index) {
                setState(() {
                  _selectedFilterIndex = index;
                });
              },
            ),
            // MissionList만 스크롤 되게
            Expanded(
              child: MissionList(filter:_selectedFilterIndex,missions: filteredMissions, onItemTap: _handleMissionTap),
            ),
          ],
        );
      },
      failure: (e, m) => Center(
        child: Text('데이터 불러오기를 실패했습니다. $m'),
      ),
    );
  }
}
