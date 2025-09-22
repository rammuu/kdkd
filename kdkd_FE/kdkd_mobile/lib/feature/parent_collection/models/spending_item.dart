import 'dart:convert';

class SpendingItem {
  final String category;
  final int amount;

  SpendingItem({
    required this.category,
    required this.amount,
  });

  SpendingItem copyWith({
    String? category,
    int? amount,
  }) {
    return SpendingItem(
      category: category ?? this.category,
      amount: amount ?? this.amount,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': category,
      'amount': amount,
    };
  }

  factory SpendingItem.fromMap(Map<String, dynamic> map) {
    return SpendingItem(
      category: map['category'] as String,
      amount: map['amount'] as int,
    );
  }

  String toJson() => json.encode(toMap());

  factory SpendingItem.fromJson(String source) => SpendingItem.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'SpendingItem(category: $category, amount: $amount)';

  @override
  bool operator ==(covariant SpendingItem other) {
    if (identical(this, other)) return true;

    return other.category == category && other.amount == amount;
  }

  @override
  int get hashCode => category.hashCode ^ amount.hashCode;
}
