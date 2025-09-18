import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kdkd_mobile/common/state/ui_state.dart';
import 'package:kdkd_mobile/feature/auth/providers/auth_provider.dart';
import 'package:kdkd_mobile/feature/common/models/account_model.dart';
import 'package:kdkd_mobile/feature/common/repositories/account_api.dart';

class RegisterAccountNotifier extends StateNotifier<AccountModel?> {
  final Ref ref;

  RegisterAccountNotifier(this.ref) : super(null);

  void setBank(String value) {
    final current = state ??
        AccountModel(
          userUuid: '',
          bankName: '',
          accountNumber: '',
          accountPassword: '',
        );
    state = current.copyWith(bankName: value);
  }

  void setAccount(String value) {
    final current = state ??
        AccountModel(
          userUuid: '',
          bankName: '',
          accountNumber: '',
          accountPassword: '',
        );
    state = current.copyWith(accountNumber: value);
  }

  void setPassword(String value) {
    final current = state ??
        AccountModel(
          userUuid: '',
          bankName: '',
          accountNumber: '',
          accountPassword: '',
        );
    state = current.copyWith(accountPassword: value);
  }

  void clear() {
    state = null;
  }

  bool get isValid =>
      state != null &&
      state!.bankName.isNotEmpty &&
      state!.accountNumber.isNotEmpty &&
      state!.accountPassword.isNotEmpty;

  Future<bool> registerAccount() async {
    if (!isValid) return false;

    try {
      final authState = ref.read(authStateProvider);
      if (authState is! Success) return false;

      final userUuid = (authState as Success).data.userUuid;
      if (userUuid == null) return false;

      final accountModel = state!.copyWith(userUuid: userUuid);

      final api = ref.read(accountApiProvider);
      final result = await api.registerAccount(
        userUuid: accountModel.userUuid,
        accountNumber: accountModel.accountNumber,
        accountPassword: accountModel.accountPassword,
        bankName: accountModel.bankName,
      );

      if (result) {
        clear();
      }

      return result;
    } catch (e) {
      return false;
    }
  }
}

final registerAccountProvider = StateNotifierProvider<RegisterAccountNotifier, AccountModel?>(
  (ref) => RegisterAccountNotifier(ref),
);
