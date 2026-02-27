import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_utils.dart';
import '../../../../core/widgets/app_avatar.dart';
import '../bloc/notifications_bloc.dart';
import '../bloc/notifications_event.dart';
import '../bloc/notifications_state.dart';

class InboxPage extends StatefulWidget {
  const InboxPage({super.key});

  @override
  State<InboxPage> createState() => _InboxPageState();
}

class _InboxPageState extends State<InboxPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabCtrl;

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 2, vsync: this);
    context.read<NotificationsBloc>().add(const LoadNotificationsEvent());
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text('Inbox', style: AppTextStyles.headlineMedium),
        actions: [
          BlocBuilder<NotificationsBloc, NotificationsState>(
            builder: (context, state) {
              if (state.unreadCount == 0) return const SizedBox.shrink();
              return TextButton(
                onPressed: () => context
                    .read<NotificationsBloc>()
                    .add(const MarkAllReadEvent()),
                child: const Text('Mark all read',
                    style: TextStyle(color: AppColors.primary, fontSize: 13)),
              );
            },
          ),
        ],
        bottom: TabBar(
          controller: _tabCtrl,
          indicatorColor: Colors.white,
          indicatorWeight: 1.5,
          labelColor: Colors.white,
          unselectedLabelColor: AppColors.textSecondary,
          tabs: const [
            Tab(text: 'All activity'),
            Tab(text: 'Mentions'),
          ],
        ),
      ),
      body: BlocBuilder<NotificationsBloc, NotificationsState>(
        builder: (context, state) {
          if (state.status == NotificationsStatus.loading) {
            return const Center(
                child: CircularProgressIndicator(color: AppColors.primary));
          }
          return TabBarView(
            controller: _tabCtrl,
            children: [
              _buildList(state.notifications),
              _buildList(state.notifications
                  .where((n) =>
                      n.type == NotifType.mention ||
                      n.type == NotifType.comment)
                  .toList()),
            ],
          );
        },
      ),
    );
  }

  Widget _buildList(List<NotificationItem> items) {
    if (items.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.inbox_outlined,
                size: 64, color: AppColors.textSecondary),
            const SizedBox(height: 16),
            const Text('No notifications yet', style: AppTextStyles.bodyMedium),
            const SizedBox(height: 8),
            const Text('Activity from people you follow\nwill appear here',
                style: AppTextStyles.bodySmall, textAlign: TextAlign.center),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: items.length,
      separatorBuilder: (_, __) => const Divider(height: 1, indent: 72),
      itemBuilder: (context, i) {
        final n = items[i];
        return _buildNotificationTile(n, i);
      },
    );
  }

  Widget _buildNotificationTile(NotificationItem n, int index) {
    return Container(
      color: n.isRead
          ? Colors.transparent
          : AppColors.backgroundCard.withValues(alpha: 0.5),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        leading: Stack(
          children: [
            AppAvatar(imageUrl: n.avatarUrl, radius: 24),
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                  color: _notifColor(n.type),
                  shape: BoxShape.circle,
                  border: const Border.fromBorderSide(
                      BorderSide(color: Colors.black, width: 1.5)),
                ),
                child: Icon(_notifIcon(n.type), color: Colors.white, size: 10),
              ),
            ),
          ],
        ),
        title: RichText(
          text: TextSpan(
            style: AppTextStyles.bodyMedium,
            children: [
              TextSpan(
                text: '${n.username} ',
                style: const TextStyle(
                    fontWeight: FontWeight.w700, color: Colors.white),
              ),
              TextSpan(
                text: n.action,
                style: const TextStyle(
                    color: Colors.white70, fontWeight: FontWeight.w400),
              ),
            ],
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(AppUtils.timeAgo(n.createdAt),
              style: AppTextStyles.caption.copyWith(fontSize: 11)),
        ),
        trailing: n.videoThumbnail != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: CachedNetworkImage(
                  imageUrl: n.videoThumbnail!,
                  width: 44,
                  height: 58,
                  fit: BoxFit.cover,
                  placeholder: (_, __) => Container(
                      width: 44, height: 58, color: AppColors.shimmerBase),
                  errorWidget: (_, __, ___) => Container(
                      width: 44, height: 58, color: AppColors.shimmerBase),
                ),
              )
            : (n.type == NotifType.follow
                ? SizedBox(
                    width: 68,
                    height: 30,
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.border),
                        padding: EdgeInsets.zero,
                      ),
                      child: const Text('Follow',
                          style: TextStyle(color: Colors.white, fontSize: 12)),
                    ),
                  )
                : null),
      ),
    )
        .animate()
        .fadeIn(delay: Duration(milliseconds: 50 * index))
        .slideX(begin: 0.05, end: 0);
  }

  Color _notifColor(NotifType type) {
    switch (type) {
      case NotifType.like:
        return AppColors.like;
      case NotifType.follow:
        return AppColors.secondary;
      case NotifType.comment:
        return AppColors.primary;
      case NotifType.mention:
        return AppColors.bookmark;
    }
  }

  IconData _notifIcon(NotifType type) {
    switch (type) {
      case NotifType.like:
        return Icons.favorite;
      case NotifType.follow:
        return Icons.person_add;
      case NotifType.comment:
        return Icons.comment;
      case NotifType.mention:
        return Icons.alternate_email;
    }
  }
}
