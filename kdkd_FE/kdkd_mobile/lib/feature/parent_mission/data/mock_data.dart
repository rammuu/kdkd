import '../models/mission_model.dart';

final List<Map<String, String>> mockChildren = [
  {'id': 'child1', 'name': '강오리'},
  {'id': 'child2', 'name': '김오리'},
  {'id': 'child3', 'name': '박오리'},
];

final List<Mission> mockMissions = [
  // Missions for 강오리 (child1)
  Mission(
    id: 'm1',
    childId: 'child1',
    title: '설거지 하기',
    description: '저녁 식사 후 설거지를 깨끗하게 해주세요.',
    reward: 1000,
    startDate: DateTime(2025, 9, 1),
    endDate: DateTime(2025, 9, 30),
    status: MissionStatus.unAchieve,
  ),
  Mission(
    id: 'm2',
    childId: 'child1',
    title: '방 청소하기',
    description: '주말마다 방을 깔끔하게 정돈합니다.',
    reward: 2000,
    startDate: DateTime(2025, 9, 1),
    endDate: DateTime(2025, 9, 30),
    status: MissionStatus.achieve,
  ),
  Mission(
    id: 'm3',
    childId: 'child1',
    title: '숙제하기',
    description: '매일 학교 숙제를 빼먹지 않고 합니다.',
    reward: 500,
    startDate: DateTime(2025, 9, 1),
    endDate: DateTime(2025, 9, 30),
    status: MissionStatus.unAchieve,
  ),
  Mission(
    id: 'm4',
    childId: 'child1',
    title: '강아지 산책시키기',
    description: '하루에 한 번, 30분 이상 강아지와 산책합니다.',
    reward: 1500,
    startDate: DateTime(2025, 9, 1),
    endDate: DateTime(2025, 9, 30),
    status: MissionStatus.achieve,
  ),

  // Missions for 김오리 (child2)
  Mission(
    id: 'm5',
    childId: 'child2',
    title: '장난감 정리하기',
    description: '놀고 난 후에는 장난감을 제자리에 정리합니다.',
    reward: 500,
    startDate: DateTime(2025, 9, 10),
    endDate: DateTime(2025, 9, 15),
    status: MissionStatus.unAchieve,
  ),
  Mission(
    id: 'm6',
    childId: 'child2',
    title: '분리수거 하기',
    description: '매주 화요일 저녁, 재활용 쓰레기를 버립니다.',
    reward: 1000,
    startDate: DateTime(2025, 9, 1),
    endDate: DateTime(2025, 9, 30),
    status: MissionStatus.unAchieve,
  ),

  // Missions for 박오리 (child3)
  Mission(
    id: 'm7',
    childId: 'child3', 
    title: '신발장 정리하기',
    description: '외출 후 신발을 신발장에 가지런히 넣습니다.',
    reward: 500,
    startDate: DateTime(2025, 9, 1),
    endDate: DateTime(2025, 9, 30),
    status: MissionStatus.achieve,
  ),
];
