import 'package:flutter_bloc/flutter_bloc.dart';
import 'notifications_event.dart';
import 'notifications_state.dart';

class NotificationsBloc extends Bloc<NotificationsEvent, NotificationsState> {
  NotificationsBloc() : super(const NotificationsState()) {
    on<LoadNotificationsEvent>(_onLoad);
    on<MarkAllReadEvent>(_onMarkAllRead);
  }

  static final List<NotificationItem> _mockNotifications = [
    NotificationItem(
      id: 'n1',
      avatarUrl: 'https://i.pravatar.cc/150?img=47',
      username: 'dance_queen_99',
      action: 'liked your video',
      videoThumbnail: 'https://picsum.photos/seed/nt1/80/80',
      createdAt: DateTime.now().subtract(const Duration(minutes: 5)),
      isRead: false,
      type: NotifType.like,
    ),
    NotificationItem(
      id: 'n2',
      avatarUrl: 'https://i.pravatar.cc/150?img=68',
      username: 'foodie_adventures',
      action: 'started following you',
      createdAt: DateTime.now().subtract(const Duration(minutes: 20)),
      isRead: false,
      type: NotifType.follow,
    ),
    NotificationItem(
      id: 'n3',
      avatarUrl: 'https://i.pravatar.cc/150?img=12',
      username: 'techwizard_dev',
      action: 'commented: "Absolutely insane content 🔥"',
      videoThumbnail: 'https://picsum.photos/seed/nt3/80/80',
      createdAt: DateTime.now().subtract(const Duration(hours: 1)),
      isRead: true,
      type: NotifType.comment,
    ),
    NotificationItem(
      id: 'n4',
      avatarUrl: 'https://i.pravatar.cc/150?img=33',
      username: 'fitness_flex',
      action: 'liked your video',
      videoThumbnail: 'https://picsum.photos/seed/nt4/80/80',
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
      isRead: true,
      type: NotifType.like,
    ),
    NotificationItem(
      id: 'n5',
      avatarUrl: 'https://i.pravatar.cc/150?img=25',
      username: 'art_by_luna',
      action: 'mentioned you in a comment',
      videoThumbnail: 'https://picsum.photos/seed/nt5/80/80',
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
      isRead: false,
      type: NotifType.mention,
    ),
    NotificationItem(
      id: 'n6',
      avatarUrl: 'https://i.pravatar.cc/150?img=57',
      username: 'comedy_king_mike',
      action: 'started following you',
      createdAt: DateTime.now().subtract(const Duration(hours: 8)),
      isRead: true,
      type: NotifType.follow,
    ),
    NotificationItem(
      id: 'n7',
      avatarUrl: 'https://i.pravatar.cc/150?img=44',
      username: 'nature_explorer',
      action: 'liked your video 3 times',
      videoThumbnail: 'https://picsum.photos/seed/nt7/80/80',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      isRead: true,
      type: NotifType.like,
    ),
    NotificationItem(
      id: 'n8',
      avatarUrl: 'https://i.pravatar.cc/150?img=5',
      username: 'trending_now',
      action: 'Your video is trending! 🔥',
      videoThumbnail: 'https://picsum.photos/seed/nt8/80/80',
      createdAt: DateTime.now().subtract(const Duration(days: 1, hours: 4)),
      isRead: false,
      type: NotifType.mention,
    ),
  ];

  Future<void> _onLoad(
      LoadNotificationsEvent event, Emitter<NotificationsState> emit) async {
    emit(state.copyWith(status: NotificationsStatus.loading));
    await Future.delayed(const Duration(milliseconds: 500));
    final unread = _mockNotifications.where((n) => !n.isRead).length;
    emit(state.copyWith(
      status: NotificationsStatus.success,
      notifications: _mockNotifications,
      unreadCount: unread,
    ));
  }

  void _onMarkAllRead(
      MarkAllReadEvent event, Emitter<NotificationsState> emit) {
    final updated =
        state.notifications.map((n) => n.copyWith(isRead: true)).toList();
    emit(state.copyWith(notifications: updated, unreadCount: 0));
  }
}
