class PaymentModel {
  final String childUuid;
  final int accountItemSeq;
  final String merchantName;
  final int paymentBalance;
  final DateTime transactedAt;

  const PaymentModel({
    required this.childUuid,
    required this.accountItemSeq,
    required this.merchantName,
    required this.paymentBalance,
    required this.transactedAt,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) => PaymentModel(
        childUuid: json['childUuid'] as String,
        accountItemSeq: (json['accountItemSeq'] as num).toInt(),
        merchantName: json['merchantName'] as String,
        paymentBalance: (json['paymentBalance'] as num).toInt(),
        transactedAt: DateTime.parse(json['transactedAt'] as String),
      );

  Map<String, dynamic> toJson() => {
        'childUuid': childUuid,
        'accountItemSeq': accountItemSeq,
        'merchantName': merchantName,
        'paymentBalance': paymentBalance,
        'transactedAt': transactedAt.toIso8601String(),
      };
}