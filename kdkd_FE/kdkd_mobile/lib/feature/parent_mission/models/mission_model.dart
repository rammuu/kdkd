class Mission {
  final String id;
  final String childId;
  final String title;
  final String description;
  final int reward;
  final DateTime startDate;
  final DateTime endDate;
  final MissionStatus status;

  Mission({
    required this.id,
    required this.childId,
    required this.title,
    required this.description,
    required this.reward,
    required this.startDate,
    required this.endDate,
    required this.status,
  });
}

enum MissionStatus { achieve, unAchieve }

enum MissionFilterStatus { all, achieve, unAchieve }
