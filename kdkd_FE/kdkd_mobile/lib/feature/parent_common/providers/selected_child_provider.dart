import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kdkd_mobile/common/state/ui_state.dart';
import 'package:kdkd_mobile/feature/parent_common/models/child_account_model.dart';
import 'package:kdkd_mobile/feature/parent_common/providers/child_accounts_provider.dart';

final selectedChildProvider = StateNotifierProvider<SelectedChildController, ChildAccountModel?>((ref) {
  return SelectedChildController(ref);
});

class SelectedChildController extends StateNotifier<ChildAccountModel?> {
  final Ref ref;

  SelectedChildController(this.ref) : super(null) {
    _initializeSelectedChild();
  }

  void _initializeSelectedChild() {
    // 자녀 계좌 목록을 감시하고 첫 번째 자녀를 기본값으로 설정
    ref.listen(childAccountsProvider, (previous, next) {
      next.when(
        idle: () {},
        loading: () {},
        success: (accounts, isFallback, fromCache) {
          _setDefaultChildIfNeeded(accounts);
        },
        failure: (error, message) {},
      );
    });

    // 초기 자녀 설정
    _setInitialChild();
  }

  void _setInitialChild() {
    final childAccountsState = ref.read(childAccountsProvider);
    childAccountsState.when(
      idle: () {},
      loading: () {},
      success: (accounts, isFallback, fromCache) {
        _setDefaultChildIfNeeded(accounts);
      },
      failure: (error, message) {},
    );
  }

  void _setDefaultChildIfNeeded(List<ChildAccountModel> accounts) {
    if (state == null && accounts.isNotEmpty) {
      state = accounts.first;
    }
  }

  void selectChild(String? childUuid) {
    if (childUuid != null) {
      final childAccounts = ref.read(childAccountsProvider.notifier).accounts;
      try {
        final child = childAccounts.firstWhere((child) => child.childUuid == childUuid);
        state = child;
      } catch (e) {
        state = null;
      }
    } else {
      state = null;
    }
  }

  void updateAutoDebit(bool isEnabled) {
    if (state != null) {
      state = state!.copyWith(isAutoDebit: isEnabled);
      // TODO: API 호출로 서버에 업데이트
    }
  }

  void updateLoanStatus(bool isLoan, int loanMoney) {
    if (state != null) {
      state = state!.copyWith(isLoan: isLoan, loanMoney: loanMoney);
      // TODO: API 호출로 서버에 업데이트
    }
  }

  void clearSelection() {
    state = null;
  }

  // 선택된 자녀의 UUID를 가져오는 getter
  String? get selectedChildUuid => state?.childUuid;

  // 선택된 자녀의 이름을 가져오는 getter
  String? get selectedChildName => state?.childName;
}
