import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kdkd_mobile/core/network/dio_client.dart';
import 'package:kdkd_mobile/feature/parent_collection/data/spending_pattern_data.dart';
import 'package:kdkd_mobile/feature/parent_collection/models/spending_pattern_model.dart';

class SpendingPattern {
  final Dio dio;

  SpendingPattern(this.dio);

  /// 자녀 소비 패턴 조회
  Future<SpendingPatternModel?> getPattern({required String childUuid}) async {
    try {
      final response = await dio.get(
        '/parents/$childUuid/pattern',
      );
      final data = Map<String, dynamic>.from(response.data);

      return SpendingPatternModel.fromMap(data);
    } catch (e) {
      print('자녀 소비 패턴 조회 에러: $e');
      // mockData를 올바른 형식으로 변환
      final convertedMockData = {
        'summary': mockPatternData2['summary'],
        'lastData': [mockPatternData2['lastData']],
        'thisData': [mockPatternData2['thisData']],
      };
      return SpendingPatternModel.fromMap(convertedMockData);
    }
  }

  /// 자녀 소비 내역 AI 피드백 조회
  Future<String?> getAiFeedback({required String childUuid}) async {
    try {
      final response = await dio.get(
        '/parents/$childUuid/feedback',
      );

      return response.data;
    } catch (e) {
      print('자녀 소비 내역 AI 피드백 조회 에러: $e');
      return '강오리 님은 소액,빈번한 소비 패턴을 보이며, 체크 카드, 캐시백 형 카드 최적화가 유리합니다.';
    }
  }
}

final spendingPatternProvider = Provider<SpendingPattern>((ref) {
  final dio = ref.watch(dioProvider);
  return SpendingPattern(dio);
});
