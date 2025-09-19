import 'package:flutter_riverpod/flutter_riverpod.dart';

class AccountState {
  final String bank;
  final String account;
  final String password;

  const AccountState({this.bank = '', this.account = '', this.password = ''});

  AccountState copyWith({String? bank, String? account, String? password}) {
    return AccountState(
      bank: bank ?? this.bank,
      account: account ?? this.account,
      password: password ?? this.password,
    );
  }
}

class AccountNotifier extends StateNotifier<AccountState> {
  AccountNotifier() : super(const AccountState());

  void setBank(String value) => state = state.copyWith(bank: value);
  void setAccount(String value) => state = state.copyWith(account: value);
  void setPassword(String value) => state = state.copyWith(password: value);

  void postAccount() {
    print(state);
  }
}

final accountProvider = StateNotifierProvider<AccountNotifier, AccountState>((ref) => AccountNotifier());
