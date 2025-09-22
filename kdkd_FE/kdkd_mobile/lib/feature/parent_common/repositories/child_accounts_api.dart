import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kdkd_mobile/core/network/dio_client.dart';
import 'package:kdkd_mobile/feature/parent_common/data/child_mock_data.dart';
import 'package:kdkd_mobile/feature/parent_common/data/parent_payment_mock_data.dart';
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

      if (accounts.isEmpty) {
        return mockChildAccounts;
      }

      return accounts;
    } catch (e) {
      return null;
    }
  }

  /// 부모 계좌 결제 내역 조회 (페이지네이션)
  Future<PaymentResponse?> getParentPayments({
    required String childUuid,
    required String month,
    required int pageNum,
    required int display,
  }) async {
    try {
      final response = await dio.get(
        '/parents/parents/$childUuid/payments',
        queryParameters: {
          'month': month,
          'pageNum': pageNum,
          'display': display,
        },
      );
      final data = Map<String, dynamic>.from(response.data);

      return PaymentResponse.fromJson(data);
    } catch (e) {
      // API 실패시 mock 데이터 반환
      await Future.delayed(Duration(milliseconds: 500)); // 실제 API 호출처럼 딜레이

      final startIndex = pageNum * display;
      final endIndex = (startIndex + display).clamp(0, mockParentPayments.length);

      if (startIndex >= mockParentPayments.length) {
        return PaymentResponse(
          totalPages: (mockParentPayments.length / display).ceil(),
          childUuid: childUuid,
          payments: [],
        );
      }

      final pagePayments = mockParentPayments.sublist(startIndex, endIndex);

      return PaymentResponse(
        totalPages: (mockParentPayments.length / display).ceil(),
        childUuid: childUuid,
        payments: pagePayments,
      );
    }
  }

  /// 용돈 지급 내역 조회 (페이지네이션)
  Future<PaymentResponse?> getAllowancePayments({
    required String month,
    required int pageNum,
    required int display,
  }) async {
    try {
      final response = await dio.get(
        '/parents/allowances',
        queryParameters: {
          'month': month,
          'pageNum': pageNum,
          'display': display,
        },
      );
      final data = Map<String, dynamic>.from(response.data);

      return PaymentResponse.fromJson(data);
    } catch (e) {
      // API 실패시 mock 데이터 반환 (용돈만 필터링)
      await Future.delayed(Duration(milliseconds: 500));

      final allowancePayments = mockParentPayments.where((payment) =>
        payment.paymentBalance > 0 &&
        (payment.merchantName.contains('용돈') ||
         payment.merchantName.contains('엄마') ||
         payment.merchantName.contains('아빠'))
      ).toList();

      final startIndex = pageNum * display;
      final endIndex = (startIndex + display).clamp(0, allowancePayments.length);

      if (startIndex >= allowancePayments.length) {
        return PaymentResponse(
          totalPages: (allowancePayments.length / display).ceil(),
          childUuid: "all-children",
          payments: [],
        );
      }

      final pagePayments = allowancePayments.sublist(startIndex, endIndex);

      return PaymentResponse(
        totalPages: (allowancePayments.length / display).ceil(),
        childUuid: "all-children",
        payments: pagePayments,
      );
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
