import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kdkd_mobile/core/network/dio_client.dart';

import '../repositories/account_repository.dart';

final accountRepositoryProvider = Provider<AccountRepository>((ref) {
  final dio = ref.watch(dioProvider); // 최신 토큰 & 설정 반영된 Dio
  return AccountRepository(dio);
});
