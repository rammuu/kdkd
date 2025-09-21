// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:kdkd_mobile/common/state/ui_state.dart';
// import 'package:kdkd_mobile/feature/parent_common/models/payment_detail_model.dart';
// import 'package:kdkd_mobile/feature/parent_common/models/payment_model.dart';
// import 'package:kdkd_mobile/feature/parent_common/repositories/child_accounts_api.dart';

// final childPaymentsProvider =
//     StateNotifierProvider.family<ChildPaymentsController, UiState<List<PaymentModel>>, String>(
//   (ref, childUuid) => ChildPaymentsController(ref, childUuid),
// );

// final paymentDetailProvider =
//     StateNotifierProvider.family<PaymentDetailController, UiState<PaymentDetailModel>, PaymentDetailParams>(
//   (ref, params) => PaymentDetailController(ref, params),
// );

// class PaymentDetailParams {
//   final String childUuid;
//   final int accountItemSeq;

//   const PaymentDetailParams({
//     required this.childUuid,
//     required this.accountItemSeq,
//   });

//   @override
//   bool operator ==(Object other) =>
//       identical(this, other) ||
//       other is PaymentDetailParams &&
//           runtimeType == other.runtimeType &&
//           childUuid == other.childUuid &&
//           accountItemSeq == other.accountItemSeq;

//   @override
//   int get hashCode => childUuid.hashCode ^ accountItemSeq.hashCode;
// }

// class ChildPaymentsController extends StateNotifier<UiState<List<PaymentModel>>> {
//   final Ref ref;
//   final String childUuid;

//   ChildPaymentsController(this.ref, this.childUuid) : super(const Idle());

//   Future<void> loadPayments(String date) async {
//     state = const Loading();
//     try {
//       final api = ref.read(childAccountsApiProvider);
//       final payments = await api.getChildPayments(childUuid, date);

//       if (payments != null) {
//         state = Success(payments);
//       } else {
//         state = const Failure('결제 내역을 불러올 수 없습니다');
//       }
//     } catch (e) {
//       state = Failure(e);
//     }
//   }

//   Future<void> refreshPayments(String date) async {
//     if (state is Success) {
//       state = Refreshing((state as Success).data);
//     } else {
//       state = const Loading();
//     }

//     try {
//       final api = ref.read(childAccountsApiProvider);
//       final payments = await api.getChildPayments(childUuid, date);

//       if (payments != null) {
//         state = Success(payments);
//       } else {
//         state = const Failure('결제 내역을 새로고침할 수 없습니다');
//       }
//     } catch (e) {
//       state = Failure(e);
//     }
//   }

//   void clearPayments() {
//     state = const Idle();
//   }

//   List<PaymentModel> get payments => state.when(
//         idle: () => [],
//         loading: () => [],
//         success: (payments, isFallback, fromCache) => payments,
//         failure: (error, message) => [],
//       );

//   bool get hasPayments => payments.isNotEmpty;

//   PaymentModel? getPaymentBySeq(int accountItemSeq) {
//     try {
//       return payments.firstWhere((payment) => payment.accountItemSeq == accountItemSeq);
//     } catch (e) {
//       return null;
//     }
//   }
// }

// class PaymentDetailController extends StateNotifier<UiState<PaymentDetailModel>> {
//   final Ref ref;
//   final PaymentDetailParams params;

//   PaymentDetailController(this.ref, this.params) : super(const Idle());

//   Future<void> loadPaymentDetail() async {
//     state = const Loading();
//     try {
//       final api = ref.read(childAccountsApiProvider);
//       final detail = await api.getPaymentDetail(params.childUuid, params.accountItemSeq);

//       if (detail != null) {
//         state = Success(detail);
//       } else {
//         state = const Failure('결제 상세 정보를 불러올 수 없습니다');
//       }
//     } catch (e) {
//       state = Failure(e);
//     }
//   }

//   void clearDetail() {
//     state = const Idle();
//   }

//   PaymentDetailModel? get detail => state.when(
//         idle: () => null,
//         loading: () => null,
//         success: (detail, isFallback, fromCache) => detail,
//         failure: (error, message) => null,
//       );
// }
