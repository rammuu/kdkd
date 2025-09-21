import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kdkd_mobile/common/state/ui_state.dart';
import 'package:kdkd_mobile/feature/parent_common/models/payment_model.dart';
import 'package:kdkd_mobile/feature/parent_common/repositories/child_accounts_api.dart';
import 'package:intl/intl.dart';

class ParentPaymentsState {
  final List<PaymentModel> payments;
  final bool isLoading;
  final bool hasMoreData;
  final int currentPage;
  final int totalPages;
  final String? error;

  const ParentPaymentsState({
    this.payments = const [],
    this.isLoading = false,
    this.hasMoreData = true,
    this.currentPage = 0,
    this.totalPages = 0,
    this.error,
  });

  ParentPaymentsState copyWith({
    List<PaymentModel>? payments,
    bool? isLoading,
    bool? hasMoreData,
    int? currentPage,
    int? totalPages,
    String? error,
  }) {
    return ParentPaymentsState(
      payments: payments ?? this.payments,
      isLoading: isLoading ?? this.isLoading,
      hasMoreData: hasMoreData ?? this.hasMoreData,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      error: error,
    );
  }
}

class ParentPaymentsNotifier extends StateNotifier<ParentPaymentsState> {
  final ChildAccountsApi _api;

  ParentPaymentsNotifier(this._api) : super(const ParentPaymentsState());

  String _currentChildUuid = '';
  String _currentMonth = DateFormat('yyyy-MM').format(DateTime.now());
  static const int _pageSize = 10;

  Future<void> loadPayments({
    required String childUuid,
    String? month,
    bool refresh = false,
  }) async {
    if (refresh) {
      state = const ParentPaymentsState();
    }

    if (state.isLoading) return;

    _currentChildUuid = childUuid;
    _currentMonth = month ?? _currentMonth;

    state = state.copyWith(isLoading: true, error: null);

    try {
      final response = await _api.getParentPayments(
        childUuid: _currentChildUuid,
        month: _currentMonth,
        pageNum: refresh ? 0 : state.currentPage,
        display: _pageSize,
      );

      if (response != null) {
        final newPayments = refresh
            ? response.payments
            : [...state.payments, ...response.payments];

        state = state.copyWith(
          payments: newPayments,
          isLoading: false,
          hasMoreData: (refresh ? 0 : state.currentPage) + 1 < response.totalPages,
          currentPage: (refresh ? 0 : state.currentPage) + 1,
          totalPages: response.totalPages,
        );
      } else {
        state = state.copyWith(
          isLoading: false,
          hasMoreData: false,
          error: '결제 내역을 불러올 수 없습니다',
        );
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        hasMoreData: false,
        error: e.toString(),
      );
    }
  }

  Future<void> loadMorePayments() async {
    if (!state.hasMoreData || state.isLoading) return;

    await loadPayments(
      childUuid: _currentChildUuid,
      month: _currentMonth,
      refresh: false,
    );
  }

  Future<void> refreshPayments() async {
    await loadPayments(
      childUuid: _currentChildUuid,
      month: _currentMonth,
      refresh: true,
    );
  }

  void changeMonth(String month) {
    _currentMonth = month;
    loadPayments(
      childUuid: _currentChildUuid,
      month: _currentMonth,
      refresh: true,
    );
  }
}

final parentPaymentsProvider = StateNotifierProvider<ParentPaymentsNotifier, ParentPaymentsState>((ref) {
  final api = ref.watch(childAccountsApiProvider);
  return ParentPaymentsNotifier(api);
});