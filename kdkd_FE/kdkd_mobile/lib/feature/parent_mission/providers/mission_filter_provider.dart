import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kdkd_mobile/feature/parent_mission/models/mission_model.dart';

final missionFilterProvider = StateProvider<IN_PROGRESS>((ref) => IN_PROGRESS.PROGRESS);

final missionFilterSelectedProvider = StateProvider<List<bool>>((ref) => [true, false]);
