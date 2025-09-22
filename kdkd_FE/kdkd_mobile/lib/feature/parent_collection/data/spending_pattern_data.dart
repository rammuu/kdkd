import 'package:kdkd_mobile/feature/parent_collection/models/spending_item.dart';
import 'package:kdkd_mobile/feature/parent_collection/models/spending_pattern_model.dart';

final SpendingPatternModel mockPatternData2 = SpendingPatternModel(
  summary: '여가 중심형',
  lastData: [
    SpendingItem(category: '식비', amount: 28000),
    SpendingItem(category: '교통', amount: 7500),
    SpendingItem(category: '쇼핑', amount: 30000),
    SpendingItem(category: '여가', amount: 45000),
    SpendingItem(category: '교육', amount: 20000),
    SpendingItem(category: '의료', amount: 12000),
    SpendingItem(category: '기타', amount: 5000),
  ],
  thisData: [
    SpendingItem(category: '식비', amount: 32000),
    SpendingItem(category: '교통', amount: 8200),
    SpendingItem(category: '쇼핑', amount: 28000),
    SpendingItem(category: '여가', amount: 60000),
    SpendingItem(category: '교육', amount: 15000),
    SpendingItem(category: '의료', amount: 8000),
    SpendingItem(category: '기타', amount: 7000),
  ],
);
