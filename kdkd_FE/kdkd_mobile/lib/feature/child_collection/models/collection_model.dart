enum CollectionStatus {
  inProgress('IN_PROGRESS'),
  success('SUCCESS');

  const CollectionStatus(this.value);
  final String value;

  static CollectionStatus fromString(String value) {
    return CollectionStatus.values.firstWhere(
      (status) => status.value == value,
      orElse: () => CollectionStatus.inProgress,
    );
  }
}

class CollectionModel {
  final String boxUuid;
  final String boxName;
  final int remain;
  final int target;
  final DateTime createdAt;
  final CollectionStatus status;
  final String? imageUrl;

  const CollectionModel({
    required this.boxUuid,
    required this.boxName,
    required this.remain,
    required this.target,
    required this.createdAt,
    required this.status,
    this.imageUrl,
  });

  factory CollectionModel.fromJson(Map<String, dynamic> json) => CollectionModel(
        boxUuid: json['boxUuid'] as String,
        boxName: json['boxName'] as String,
        remain: (json['remain'] as num).toInt(),
        target: (json['target'] as num).toInt(),
        createdAt: DateTime.parse(json['createdAt'] as String),
        status: CollectionStatus.fromString(json['status'] as String),
        imageUrl: json['imageUrl'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'boxUuid': boxUuid,
        'boxName': boxName,
        'remain': remain,
        'target': target,
        'createdAt': createdAt.toIso8601String(),
        'status': status.value,
        'imageUrl': imageUrl,
      };

  /// 현재 저금된 금액 (목표 - 남은 금액)
  int get savedAmount => target - remain;

  /// 진행률 (0.0 ~ 1.0)
  double get progress => remain == 0 ? 1.0 : savedAmount / target;

  /// 완료 여부
  bool get isCompleted => status == CollectionStatus.success;

  CollectionModel copyWith({
    String? boxUuid,
    String? boxName,
    int? remain,
    int? target,
    DateTime? createdAt,
    CollectionStatus? status,
    String? imageUrl,
  }) {
    return CollectionModel(
      boxUuid: boxUuid ?? this.boxUuid,
      boxName: boxName ?? this.boxName,
      remain: remain ?? this.remain,
      target: target ?? this.target,
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}