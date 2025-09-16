import 'package:kdkd_mobile/feature/child_mission/models/misson_model.dart';

final List<MissionModel> mockMissions = [
  MissionModel(
    missionUuid: "mission-001",
    missionTitle: "방 청소하기",
    missionDesc: "주말 동안 방을 깨끗하게 청소하기",
    startDay: DateTime(2025, 9, 10),
    endDay: DateTime(2025, 9, 12),
    reward: 5000,
    missionStatus: IN_PROGRESS.start,
  ),
  MissionModel(
    missionUuid: "mission-002",
    missionTitle: "숙제 끝내기",
    missionDesc: "학교 숙제를 전부 완료하기",
    startDay: DateTime(2025, 9, 11),
    endDay: DateTime(2025, 9, 11),
    reward: 3000,
    missionStatus: IN_PROGRESS.inProgress,
  ),
  MissionModel(
    missionUuid: "mission-003",
    missionTitle: "쓰레기 버리기",
    missionDesc: "저녁에 분리수거 쓰레기 버리기",
    startDay: DateTime(2025, 9, 9),
    endDay: DateTime(2025, 9, 9),
    reward: 1000,
    missionStatus: IN_PROGRESS.completed,
  ),
  MissionModel(
    missionUuid: "mission-004",
    missionTitle: "책 10쪽 읽기",
    missionDesc: "오늘 자기 전까지 책 10쪽 읽기",
    startDay: DateTime(2025, 9, 10),
    endDay: DateTime(2025, 9, 10),
    reward: 2000,
    missionStatus: IN_PROGRESS.start,
  ),
];
