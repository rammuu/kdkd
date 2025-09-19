import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kdkd_mobile/core/network/dio_client.dart';
import 'package:kdkd_mobile/feature/parent_common/data/child_mock_data.dart';
import 'package:kdkd_mobile/feature/parent_common/models/child_account_model.dart';
import 'package:kdkd_mobile/feature/parent_common/models/payment_detail_model.dart';
import 'package:kdkd_mobile/feature/parent_common/models/payment_model.dart';

class ChildAccountsApi {
  final Dio dio;

  ChildAccountsApi(this.dio);

  // 자녀 계좌 목록 조회
  Future<List<ChildAccountModel>?> getChildAccounts() async {
    try {
      final response = await dio.get('/parents/children/accounts');
      final data = response.data as List<dynamic>;

      final accounts = data.map((item) => ChildAccountModel.fromMap(item as Map<String, dynamic>)).toList();

      // 실제 API에서 빈 리스트가 반환되면 Mock 데이터 사용
      if (accounts.isEmpty) {
        return mockChildAccounts;
      }

      return accounts;
    } catch (e) {
      return null;
    }
  }

  Future<List<PaymentModel>?> getChildPayments(String childUuid, String date) async {
    try {
      final response = await dio.post(
        '/parents/parents/$childUuid/payments',
        data: {'date': date},
      );
      final data = response.data as List<dynamic>;

      return data.map((item) => PaymentModel.fromJson(item as Map<String, dynamic>)).toList();
    } catch (e) {
      return null;
    }
  }

  Future<PaymentDetailModel?> getPaymentDetail(String childUuid, int accountItemSeq) async {
    try {
      final response = await dio.post(
        '/parents/parents/$childUuid/payments/$accountItemSeq',
        data: {'accountItemSeq': accountItemSeq},
      );
      final data = Map<String, dynamic>.from(response.data);

      return PaymentDetailModel.fromJson(data);
    } catch (e) {
      return null;
    }
  }
}

final childAccountsApiProvider = Provider<ChildAccountsApi>((ref) {
  final dio = ref.watch(dioProvider);
  return ChildAccountsApi(dio);
});
