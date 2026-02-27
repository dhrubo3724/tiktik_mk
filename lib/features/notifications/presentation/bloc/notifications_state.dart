import 'package:equatable/equatable.dart';

enum NotifType { like, follow, comment, mention }

class NotificationItem extends Equatable {
  final String id;
  final String avatarUrl;
  final String username;
  final String action;
  final String? videoThumbnail;
  final DateTime createdAt;
  final bool isRead;
  final NotifType type;

  const NotificationItem({
    required this.id,
    required this.avatarUrl,
    required this.username,
    required this.action,
    this.videoThumbnail,
    required this.createdAt,
    this.isRead = false,
    required this.type,
  });

  NotificationItem copyWith({bool? isRead}) => NotificationItem(
        id: id,
        avatarUrl: avatarUrl,
        username: username,
        action: action,
        videoThumbnail: videoThumbnail,
        createdAt: createdAt,
        isRead: isRead ?? this.isRead,
        type: type,
      );

  @override
  List<Object?> get props => [id, username, action, isRead, type];
}

enum NotificationsStatus { initial, loading, success, failure }

class NotificationsState extends Equatable {
  final NotificationsStatus status;
  final List<NotificationItem> notifications;
  final int unreadCount;

  const NotificationsState({
    this.status = NotificationsStatus.initial,
    this.notifications = const [],
    this.unreadCount = 0,
  });

  NotificationsState copyWith({
    NotificationsStatus? status,
    List<NotificationItem>? notifications,
    int? unreadCount,
  }) {
    return NotificationsState(
      status: status ?? this.status,
      notifications: notifications ?? this.notifications,
      unreadCount: unreadCount ?? this.unreadCount,
    );
  }

  @override
  List<Object?> get props => [status, notifications, unreadCount];
}
