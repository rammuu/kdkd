// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:kdkd_mobile/feature/parent_collection/models/spending_item.dart';

class SpendingPatternModel {
  final String? summary;
  final List<SpendingItem>? lastData;
  final List<SpendingItem>? thisData;

  SpendingPatternModel({
    this.summary,
    this.lastData,
    this.thisData,
  });

  SpendingPatternModel copyWith({
    String? summary,
    List<SpendingItem>? lastData,
    List<SpendingItem>? thisData,
  }) {
    return SpendingPatternModel(
      summary: summary ?? this.summary,
      lastData: lastData ?? this.lastData,
      thisData: thisData ?? this.thisData,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'summary': summary,
      'lastData': lastData?.map((x) => x.toMap()).toList(),
      'thisData': thisData?.map((x) => x.toMap()).toList(),
    };
  }

  factory SpendingPatternModel.fromMap(Map<String, dynamic> map) {
    return SpendingPatternModel(
      summary: map['summary'] as String?,
      lastData: map['lastData'] != null
          ? List<SpendingItem>.from(
              (map['lastData'] as List).map<SpendingItem>(
                (x) => SpendingItem.fromMap(x as Map<String, dynamic>),
              ),
            )
          : null,
      thisData: map['thisData'] != null
          ? List<SpendingItem>.from(
              (map['thisData'] as List).map<SpendingItem>(
                (x) => SpendingItem.fromMap(x as Map<String, dynamic>),
              ),
            )
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory SpendingPatternModel.fromJson(String source) =>
      SpendingPatternModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'SpendingPatternModel(summary: $summary, lastData: $lastData, thisData: $thisData)';

  @override
  bool operator ==(covariant SpendingPatternModel other) {
    if (identical(this, other)) return true;

    return other.summary == summary && listEquals(other.lastData, lastData) && listEquals(other.thisData, thisData);
  }

  @override
  int get hashCode => summary.hashCode ^ lastData.hashCode ^ thisData.hashCode;
}
