// import 'dart:convert';

// //! 백엔드에 정보 받아서 수정
// enum IN_PROGRESS {
//   start,
//   inProgress,
//   completed;

//   /// 문자열 → Enum 매핑
//   static IN_PROGRESS fromString(String value) {
//     return IN_PROGRESS.values.firstWhere(
//       (e) => e.name == value,
//       orElse: () => IN_PROGRESS.start,
//     );
//   }
// }

// class MissionModel {
//   final String missionUuid;
//   final String missionTitle;
//   final String missionDesc;
//   final DateTime startDay;
//   final DateTime endDay;
//   final int reward;
//   final IN_PROGRESS missionStatus;

//   MissionModel({
//     required this.missionUuid,
//     required this.missionTitle,
//     required this.missionDesc,
//     required this.startDay,
//     required this.endDay,
//     required this.reward,
//     required this.missionStatus,
//   });

//   MissionModel copyWith({
//     String? missionUuid,
//     String? missionTitle,
//     String? missionDesc,
//     DateTime? startDay,
//     DateTime? endDay,
//     int? reward,
//     IN_PROGRESS? missionStatus,
//   }) {
//     return MissionModel(
//       missionUuid: missionUuid ?? this.missionUuid,
//       missionTitle: missionTitle ?? this.missionTitle,
//       missionDesc: missionDesc ?? this.missionDesc,
//       startDay: startDay ?? this.startDay,
//       endDay: endDay ?? this.endDay,
//       reward: reward ?? this.reward,
//       missionStatus: missionStatus ?? this.missionStatus,
//     );
//   }

//   Map<String, dynamic> toMap() {
//     return <String, dynamic>{
//       'missionUuid': missionUuid,
//       'missionTitle': missionTitle,
//       'missionDesc': missionDesc,
//       'startDay': startDay.millisecondsSinceEpoch,
//       'endDay': endDay.millisecondsSinceEpoch,
//       'reward': reward,
//       'missionStatus': missionStatus.name, // enum → String
//     };
//   }

//   factory MissionModel.fromMap(Map<String, dynamic> map) {
//     return MissionModel(
//       missionUuid: map['missionUuid'] as String,
//       missionTitle: map['missionTitle'] as String,
//       missionDesc: map['missionDesc'] as String,
//       startDay: DateTime.fromMillisecondsSinceEpoch(map['startDay'] as int),
//       endDay: DateTime.fromMillisecondsSinceEpoch(map['endDay'] as int),
//       reward: map['reward'] as int,
//       missionStatus: IN_PROGRESS.fromString(map['missionStatus'] as String),
//     );
//   }

//   String toJson() => json.encode(toMap());

//   factory MissionModel.fromJson(String source) => MissionModel.fromMap(json.decode(source) as Map<String, dynamic>);

//   @override
//   String toString() {
//     return 'MissionModel(missionUuid: $missionUuid, missionTitle: $missionTitle, missionDesc: $missionDesc, startDay: $startDay, endDay: $endDay, reward: $reward, missionStatus: $missionStatus)';
//   }

//   @override
//   bool operator ==(covariant MissionModel other) {
//     if (identical(this, other)) return true;

//     return other.missionUuid == missionUuid &&
//         other.missionTitle == missionTitle &&
//         other.missionDesc == missionDesc &&
//         other.startDay == startDay &&
//         other.endDay == endDay &&
//         other.reward == reward &&
//         other.missionStatus == missionStatus;
//   }

//   @override
//   int get hashCode {
//     return missionUuid.hashCode ^
//         missionTitle.hashCode ^
//         missionDesc.hashCode ^
//         startDay.hashCode ^
//         endDay.hashCode ^
//         reward.hashCode ^
//         missionStatus.hashCode;
//   }
// }
