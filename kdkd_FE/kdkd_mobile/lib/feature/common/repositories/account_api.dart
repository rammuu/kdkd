import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kdkd_mobile/core/network/dio_client.dart';

class AccountApi {
  final Dio dio;

  AccountApi(this.dio);

  Future<bool> registerAccount({
    required String userUuid,
    required String accountNumber,
    required String accountPassword,
    required String bankName,
  }) async {
    try {
      await dio.post(
        '/accounts/accountFirst',
        data: {
          'userUuid': userUuid,
          'accountNumber': accountNumber,
          'accountPassword': accountPassword,
          'bankName': bankName,
        },
      );

      return true;
    } catch (e) {
      return false;
    }
  }
}

final accountApiProvider = Provider<AccountApi>((ref) {
  final dio = ref.watch(dioProvider);
  return AccountApi(dio);
});
