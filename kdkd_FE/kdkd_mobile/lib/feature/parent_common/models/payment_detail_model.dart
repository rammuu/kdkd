class PaymentDetailModel {
  final double latitude;
  final double longitude;
  final String categoryName;
  final String merchandName;
  final DateTime transactedAt;
  final int paymentBalance;

  const PaymentDetailModel({
    required this.latitude,
    required this.longitude,
    required this.categoryName,
    required this.merchandName,
    required this.transactedAt,
    required this.paymentBalance,
  });

  factory PaymentDetailModel.fromJson(Map<String, dynamic> json) => PaymentDetailModel(
        latitude: (json['latitude'] as num).toDouble(),
        longitude: (json['longitude'] as num).toDouble(),
        categoryName: json['categoryName'] as String,
        merchandName: json['merchandName'] as String,
        transactedAt: DateTime.parse(json['transactedAt'] as String),
        paymentBalance: (json['paymentBalance'] as num).toInt(),
      );

  Map<String, dynamic> toJson() => {
        'latitude': latitude,
        'longitude': longitude,
        'categoryName': categoryName,
        'merchandName': merchandName,
        'transactedAt': transactedAt.toIso8601String(),
        'paymentBalance': paymentBalance,
      };
}
