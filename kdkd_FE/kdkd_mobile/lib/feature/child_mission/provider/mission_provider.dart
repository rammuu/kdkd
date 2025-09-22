import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kdkd_mobile/common/state/ui_state.dart';
import 'package:kdkd_mobile/feature/child_mission/data/mock_data.dart';
import 'package:kdkd_mobile/feature/child_mission/repositories/mission_api.dart';
import 'package:kdkd_mobile/feature/parent_mission/models/mission_model.dart';

class MissionNotifier extends StateNotifier<UiState<List<MissionModel>>> {
  final MissionApi api;

  MissionNotifier(this.api) : super(const Idle()) {
    fetchMissions('123');
  }

  /// 최초 로딩
  Future<void> fetchMissions(String childUuid) async {
    state = const Loading();
    try {
      final data = await api.getChildMissions(childUuid);
      state = Success(data);
    } catch (e) {
      print(e);
      state = Success(mockMissions);
      // state = Failure(e, message: e.toString());
    }
  }

  /// 새로고침 (기존 데이터 유지)
  Future<void> refreshMissions(String childUuid) async {
    final prev = state.dataOrNull ?? [];
    state = Refreshing(prev);
    try {
      final data = await api.getChildMissions(childUuid);
      state = Success(data);
    } catch (e) {
      // state = Success(mockMissions);
      state = Failure(e, message: e.toString());
    }
  }

  Future<void> completeMission(String missionUuid) async {
    final previousState = state;

    if (state is Success<List<MissionModel>>) {
      final missions = (state as Success<List<MissionModel>>).data;
      final updatedMissions = missions.map((mission) {
        if (mission.missionUuid == missionUuid) {
          return mission.copyWith(missionStatus: MissionStatus.SUCCESS);
        }
        return mission;
      }).toList();
      state = Success(updatedMissions);
    }

    try {
      await api.completeMission(missionUuid);
      // Optionally, refetch or confirm success
    } catch (e) {
      state = previousState; // Revert on failure
      // Optionally, notify the user
    }
  }
}

/// Provider 등록
final missionProvider = StateNotifierProvider<MissionNotifier, UiState<List<MissionModel>>>((ref) {
  final api = ref.watch(missionApiProvider);
  return MissionNotifier(api);
});
