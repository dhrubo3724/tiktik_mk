import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../theme/app_colors.dart';
import '../../features/feed/presentation/bloc/feed_bloc.dart';
import '../../features/feed/presentation/bloc/feed_event.dart';
import '../../features/feed/presentation/pages/feed_page.dart';
import '../../features/discover/presentation/bloc/discover_bloc.dart';
import '../../features/discover/presentation/bloc/discover_event.dart';
import '../../features/discover/presentation/pages/discover_page.dart';
import '../../features/profile/presentation/bloc/profile_bloc.dart';
import '../../features/profile/presentation/bloc/profile_event.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/notifications/presentation/bloc/notifications_bloc.dart';
import '../../features/notifications/presentation/bloc/notifications_event.dart';
import '../../features/notifications/presentation/bloc/notifications_state.dart';
import '../../features/notifications/presentation/pages/inbox_page.dart';
import '../../features/upload/presentation/bloc/upload_bloc.dart';
import '../../features/upload/presentation/pages/upload_page.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _currentIndex = 0;

  // Keep pages alive between tab switches
  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      const FeedPage(),
      const DiscoverPage(),
      const _UploadPlaceholder(),
      const InboxPage(),
      const ProfilePage(),
    ];
  }

  void _onTabTapped(int index) {
    if (index == 2) {
      // Upload: open as modal, no tab switch
      _openUpload();
      return;
    }
    if (_currentIndex == index) return;

    // Trigger loads on tab-switch
    if (index == 0) {
      context.read<FeedBloc>().add(const LoadVideosEvent());
    } else if (index == 1) {
      context.read<DiscoverBloc>().add(const LoadDiscoverEvent());
    } else if (index == 3) {
      context.read<NotificationsBloc>().add(const LoadNotificationsEvent());
    } else if (index == 4) {
      context.read<ProfileBloc>().add(const LoadCurrentUserProfileEvent());
    }

    setState(() => _currentIndex = index);

    // Status bar style: white on feed, dark on others
    SystemChrome.setSystemUIOverlayStyle(
      index == 0
          ? const SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: Brightness.light)
          : const SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: Brightness.light),
    );
  }

  void _openUpload() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BlocProvider<UploadBloc>(
        create: (_) => UploadBloc(),
        child: Container(
          height: MediaQuery.of(context).size.height * 0.95,
          decoration: const BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
          child: const UploadPage(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBody: true,
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: _currentIndex == 0
            ? Colors.black.withValues(alpha: 0.85)
            : AppColors.bottomNavBg,
        border:
            const Border(top: BorderSide(color: AppColors.divider, width: 0.5)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 56,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(0, Icons.home_outlined, Icons.home, 'Home'),
              _navItem(1, Icons.search_outlined, Icons.search, 'Discover'),
              _uploadButton(),
              _inboxNavItem(),
              _navItem(4, Icons.person_outline, Icons.person, 'Profile'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(int index, IconData icon, IconData activeIcon, String label) {
    final isActive = _currentIndex == index;
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _onTabTapped(index),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(isActive ? activeIcon : icon,
                color: isActive ? Colors.white : AppColors.textSecondary,
                size: 26),
            const SizedBox(height: 2),
            Text(label,
                style: TextStyle(
                  color: isActive ? Colors.white : AppColors.textSecondary,
                  fontSize: 10,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                )),
          ],
        ),
      ),
    );
  }

  Widget _inboxNavItem() {
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _onTabTapped(3),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  _currentIndex == 3 ? Icons.inbox : Icons.inbox_outlined,
                  color: _currentIndex == 3
                      ? Colors.white
                      : AppColors.textSecondary,
                  size: 26,
                ),
                const SizedBox(height: 2),
                Text('Inbox',
                    style: TextStyle(
                      color: _currentIndex == 3
                          ? Colors.white
                          : AppColors.textSecondary,
                      fontSize: 10,
                      fontWeight: _currentIndex == 3
                          ? FontWeight.w600
                          : FontWeight.w400,
                    )),
              ],
            ),
            // Unread badge
            BlocBuilder<NotificationsBloc, NotificationsState>(
              builder: (context, state) {
                if (state.unreadCount == 0) return const SizedBox.shrink();
                return Positioned(
                  top: 6,
                  right: 20,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      state.unreadCount > 99 ? '99+' : '${state.unreadCount}',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.w700),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _uploadButton() {
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _onTabTapped(2),
        child: Center(
          child: SizedBox(
            width: 50,
            height: 32,
            child: Stack(
              children: [
                // Cyan shadow layer
                Positioned(
                  left: 0,
                  child: Container(
                    width: 40,
                    height: 32,
                    decoration: BoxDecoration(
                      color: AppColors.secondary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                // Red shadow layer
                Positioned(
                  right: 0,
                  child: Container(
                    width: 40,
                    height: 32,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                // White center
                Center(
                  child: Container(
                    width: 40,
                    height: 32,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.add, color: Colors.black, size: 22),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _UploadPlaceholder extends StatelessWidget {
  const _UploadPlaceholder();

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
