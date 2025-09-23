import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kdkd_mobile/common/state/ui_state.dart';
import 'package:kdkd_mobile/feature/pay/repositories/pay_api.dart';

class PayNotifier extends StateNotifier<UiState<bool>> {
  final PayApi _payApi;

  PayNotifier(this._payApi) : super(const Idle());

  /// ©» °
  Future<bool> sendAllowance({
    required String childUuid,
    required int amount,
  }) async {
    state = const Loading();

    try {
      final success = await _payApi.sendAllowance(
        childUuid: childUuid,
        amount: amount,
      );

      if (success) {
        state = const Success(true);
        return true;
      } else {
        state = const Failure("©» °– ‰(àµ»‰");
        return false;
      }
    } catch (e) {
      state = Failure(e);
      return false;
    }
  }

  void reset() {
    state = const Idle();
  }
}

final payProvider = StateNotifierProvider<PayNotifier, UiState<bool>>((ref) {
  final payApi = ref.watch(payApiProvider);
  return PayNotifier(payApi);
});