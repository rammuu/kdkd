import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kdkd_mobile/common/state/ui_state.dart';
import 'package:kdkd_mobile/feature/parent_common/models/child_account_model.dart';
import 'package:kdkd_mobile/feature/parent_common/providers/child_accounts_provider.dart';
import 'package:kdkd_mobile/feature/parent_collection/repositories/loan_api.dart';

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
      _fetchLoanStatusForChild(accounts.first.childUuid);
    }
  }

  void selectChild(String? childUuid) {
    if (childUuid != null) {
      final childAccounts = ref.read(childAccountsProvider.notifier).accounts;
      try {
        final child = childAccounts.firstWhere((child) => child.childUuid == childUuid);
        state = child;
        _fetchLoanStatusForChild(childUuid);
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

  // 빌리기 상태를 조회하고 자녀 정보를 업데이트
  Future<void> _fetchLoanStatusForChild(String childUuid) async {
    try {
      final loanApi = ref.read(loanApiProvider);
      final loanModel = await loanApi.getLoanStatus(childUuid: childUuid);

      if (loanModel != null && state != null) {
        // API에서 받은 빌리기 정보로 자녀 모델 업데이트
        final isLoan = loanModel.loanStatus != 'NOT_APPLIED';
        state = state!.copyWith(
          isLoan: isLoan,
          loanMoney: isLoan ? loanModel.loanAmount : null,
          loanDay: isLoan ? loanModel.loanDate : null,
        );
      }
    } catch (e) {
      // 에러 발생시 빌리기 상태를 false로 설정
      if (state != null) {
        state = state!.copyWith(
          isLoan: false,
          loanMoney: null,
          loanDay: null,
        );
      }
    }
  }
}
