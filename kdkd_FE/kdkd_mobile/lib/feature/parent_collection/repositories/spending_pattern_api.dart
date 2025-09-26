import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kdkd_mobile/core/network/dio_client.dart';
import 'package:kdkd_mobile/feature/parent_collection/models/spending_pattern_model.dart';

class SpendingPattern {
  final Dio dio;

  SpendingPattern(this.dio);

  /// 자녀 소비 패턴 조회
  Future<SpendingPatternModel?> getPattern({required String childUuid, required String yearMonth}) async {
    try {
      final response = await dio.get(
        '/parents/$childUuid/pattern',
        queryParameters: {
          "yearMonth": yearMonth,
        },
      );

      final data = Map<String, dynamic>.from(response.data);

      return SpendingPatternModel.fromMap(data);
    } catch (e) {
      print('자녀 소비 패턴 조회 에러: $e');

      return null;
    }
  }

  /// 자녀 소비 내역 AI 피드백 조회
  Future<String?> getAiFeedback({required String childUuid}) async {
    // 현재 날짜(년-월)
    final now = DateTime.now();
    final yearMonth = "${now.year}-${now.month.toString().padLeft(2, '0')}";

    try {
      final response = await dio.get(
        '/parents/$childUuid/feedback',
        queryParameters: {
          "yearMonth": yearMonth,
        },
      );

      return response.data;
    } catch (e) {
      print('자녀 소비 내역 AI 피드백 조회 에러: $e');
      return '소비 내역 AI 피드백 조회 실패';
    }
  }
}

final spendingPatternProvider = Provider<SpendingPattern>((ref) {
  final dio = ref.watch(dioProvider);
  return SpendingPattern(dio);
});
