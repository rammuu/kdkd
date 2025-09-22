// import 'package:dio/dio.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:kdkd_mobile/core/network/dio_client.dart';
// import 'package:kdkd_mobile/feature/parent_collection/data/spending_history_data.dart';
// import 'package:kdkd_mobile/feature/parent_collection/data/spending_history_detail_data.dart';
// import 'package:kdkd_mobile/feature/parent_collection/models/spending_history_detail_model.dart';
// import 'package:kdkd_mobile/feature/parent_collection/models/spending_history_model.dart';

// class SpendingHistoryApi {
//   final Dio _dio;

//   SpendingHistoryApi(this._dio);

//   Future<List<SpendingHistoryModel>> getSpendingHistory(String childUuid) async {
//     try {
//       final response = await _dio.get('/parents/$childUuid/payments');

//       if (response.statusCode == 200) {
//         final List<dynamic> data = response.data['data'] ?? [];
//         return data.map((json) => SpendingHistoryModel.fromMap(json)).toList();
//       } else {
//         throw Exception('Failed to load spending history');
//       }
//     } catch (e) {
//       // 데이터가 없을 때 mockdata
//       return spendingHistoryData[childUuid] ?? [];
//       throw Exception('Error fetching spending history: $e');
//     }
//   }

//   Future<SpendingHistoryDetailModel> getSpendingDetailHistory(String childUuid, String accountItemSeq) async {
//     try {
//       final response = await _dio.get('/parents/$childUuid/payments/$accountItemSeq');

//       if (response.statusCode == 200) {
//         final Map<String, dynamic> data = response.data['data'] ?? [];
//         return SpendingHistoryDetailModel.fromMap(data);
//       } else {
//         throw Exception('Failed to load spending Detail history');
//       }
//     } catch (e) {
//       // 데이터가 없을 때 mockdata에서 accountItemSeq로 찾아서 반환
//       final mockDetail = mockSpendingHistoryDetails.firstWhere(
//         (detail) => detail.paymentUuid == accountItemSeq,
//         orElse: () => mockSpendingHistoryDetails.first, // 없으면 첫 번째 데이터 반환
//       );
//       return mockDetail;
//     }
//   }
// }

// final spendingHistoryApiProvider = Provider<SpendingHistoryApi>((ref) {
//   final dio = ref.watch(dioProvider);
//   return SpendingHistoryApi(dio);
// });
