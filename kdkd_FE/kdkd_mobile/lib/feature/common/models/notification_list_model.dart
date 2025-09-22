import 'dart:convert';

class NotificationItem {
  final String alertId;
  final String title;
  final String message;
  final String type;
  final bool isRead;
  final DateTime createdAt;
  final Map<String, dynamic>? metadata;

  NotificationItem({
    required this.alertId,
    required this.title,
    required this.message,
    required this.type,
    required this.isRead,
    required this.createdAt,
    this.metadata,
  });

  NotificationItem copyWith({
    String? alertId,
    String? title,
    String? message,
    String? type,
    bool? isRead,
    DateTime? createdAt,
    Map<String, dynamic>? metadata,
  }) {
    return NotificationItem(
      alertId: alertId ?? this.alertId,
      title: title ?? this.title,
      message: message ?? this.message,
      type: type ?? this.type,
      isRead: isRead ?? this.isRead,
      createdAt: createdAt ?? this.createdAt,
      metadata: metadata ?? this.metadata,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertId': alertId,
      'title': title,
      'message': message,
      'type': type,
      'isRead': isRead,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'metadata': metadata,
    };
  }

  factory NotificationItem.fromMap(Map<String, dynamic> map) {
    return NotificationItem(
      alertId: map['alertId'] as String,
      title: map['title'] as String,
      message: map['message'] as String,
      type: map['type'] as String,
      isRead: map['isRead'] as bool,
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt'] as int),
      metadata: map['metadata'] != null ? Map<String, dynamic>.from(map['metadata'] as Map) : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory NotificationItem.fromJson(String source) =>
      NotificationItem.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'NotificationItem(alertId: $alertId, title: $title, message: $message, type: $type, isRead: $isRead, createdAt: $createdAt, metadata: $metadata)';
  }

  @override
  bool operator ==(covariant NotificationItem other) {
    if (identical(this, other)) return true;

    return other.alertId == alertId &&
        other.title == title &&
        other.message == message &&
        other.type == type &&
        other.isRead == isRead &&
        other.createdAt == createdAt &&
        other.metadata == metadata;
  }

  @override
  int get hashCode {
    return alertId.hashCode ^
        title.hashCode ^
        message.hashCode ^
        type.hashCode ^
        isRead.hashCode ^
        createdAt.hashCode ^
        metadata.hashCode;
  }
}

class NotificationListResponse {
  final List<NotificationItem> notifications;
  final int totalCount;
  final int currentPage;
  final int totalPages;
  final bool hasNext;

  NotificationListResponse({
    required this.notifications,
    required this.totalCount,
    required this.currentPage,
    required this.totalPages,
    required this.hasNext,
  });

  NotificationListResponse copyWith({
    List<NotificationItem>? notifications,
    int? totalCount,
    int? currentPage,
    int? totalPages,
    bool? hasNext,
  }) {
    return NotificationListResponse(
      notifications: notifications ?? this.notifications,
      totalCount: totalCount ?? this.totalCount,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      hasNext: hasNext ?? this.hasNext,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'notifications': notifications.map((x) => x.toMap()).toList(),
      'totalCount': totalCount,
      'currentPage': currentPage,
      'totalPages': totalPages,
      'hasNext': hasNext,
    };
  }

  factory NotificationListResponse.fromMap(Map<String, dynamic> map) {
    return NotificationListResponse(
      notifications: List<NotificationItem>.from(
        (map['notifications'] as List).map<NotificationItem>(
          (x) => NotificationItem.fromMap(x as Map<String, dynamic>),
        ),
      ),
      totalCount: map['totalCount'] as int,
      currentPage: map['currentPage'] as int,
      totalPages: map['totalPages'] as int,
      hasNext: map['hasNext'] as bool,
    );
  }

  String toJson() => json.encode(toMap());

  factory NotificationListResponse.fromJson(String source) =>
      NotificationListResponse.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'NotificationListResponse(notifications: $notifications, totalCount: $totalCount, currentPage: $currentPage, totalPages: $totalPages, hasNext: $hasNext)';
  }

  @override
  bool operator ==(covariant NotificationListResponse other) {
    if (identical(this, other)) return true;

    return other.notifications == notifications &&
        other.totalCount == totalCount &&
        other.currentPage == currentPage &&
        other.totalPages == totalPages &&
        other.hasNext == hasNext;
  }

  @override
  int get hashCode {
    return notifications.hashCode ^ totalCount.hashCode ^ currentPage.hashCode ^ totalPages.hashCode ^ hasNext.hashCode;
  }
}
