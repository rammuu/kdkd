import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kdkd_mobile/core/network/dio_client.dart';
import 'package:kdkd_mobile/feature/parent_mission/data/mock_data.dart';
import 'package:kdkd_mobile/feature/parent_mission/models/mission_model.dart';

class MissionApi {
  final Dio _dio;

  MissionApi(this._dio);

  // 미션 목록 조회
  Future<List<MissionModel>> getMissionList(String childUuid) async {
    try {
      final response = await _dio.get('/parents/missions/list', data: {"childUuid": childUuid});

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data['data'] ?? [];
        return data.map((json) => MissionModel.fromMap(json)).toList();
      } else {
        throw Exception('Failed to load mission list');
      }
    } catch (e) {
      // Mock data 사용
      return mockMissions[childUuid] ?? [];
    }
  }

  // 미션 생성
  Future<MissionModel> createMission({
    required String childUuid,
    required String missionName,
    required String missionContent,
    required int reward,
    required DateTime endAt,
  }) async {
    try {
      final response = await _dio.post(
        '/parents/missions',
        data: {
          'childUuid': childUuid,
          'missionName': missionName,
          'missionContent': missionContent,
          'reward': reward,
          'endAt': endAt,
        },
      );

      if (response.statusCode == 201) {
        return MissionModel.fromMap(response.data['data']);
      } else {
        throw Exception('Failed to create mission');
      }
    } catch (e) {
      throw Exception('Error creating mission: $e');
    }
  }

  // 미션 성공 처리

  // 미션 삭제
  Future<void> deleteMission({
    required String missionUuid,
  }) async {
    try {
      await _dio.delete(
        '/parents/missions/$missionUuid',
      );
    } catch (e) {
      throw Exception('Error creating mission: $e');
    }
  }
}

final missionApiProvider = Provider<MissionApi>((ref) {
  final dio = ref.watch(dioProvider);
  return MissionApi(dio);
});
