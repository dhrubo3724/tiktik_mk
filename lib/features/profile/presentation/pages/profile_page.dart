import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_utils.dart';
import '../../../../core/widgets/app_avatar.dart';

import '../../../feed/domain/entities/video_entity.dart';
import '../bloc/profile_bloc.dart';
import '../bloc/profile_event.dart';
import '../bloc/profile_state.dart';
import 'edit_profile_page.dart';

class ProfilePage extends StatefulWidget {
  final String? userId; // null = current user
  const ProfilePage({super.key, this.userId});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabCtrl;

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 2, vsync: this);
    _tabCtrl.addListener(() {
      if (!_tabCtrl.indexIsChanging) {
        context.read<ProfileBloc>().add(SwitchProfileTabEvent(_tabCtrl.index));
      }
    });
    if (widget.userId != null) {
      context.read<ProfileBloc>().add(LoadProfileEvent(widget.userId!));
    } else {
      context.read<ProfileBloc>().add(const LoadCurrentUserProfileEvent());
    }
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
      body: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          if (state.status == ProfileStatus.loading && state.user == null) {
            return _buildLoading();
          }
          if (state.status == ProfileStatus.failure) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline,
                      color: AppColors.error, size: 48),
                  const SizedBox(height: 12),
                  Text(state.errorMessage ?? 'Error',
                      style: AppTextStyles.bodyMedium),
                ],
              ),
            );
          }
          if (state.user == null) return const SizedBox.shrink();
          return _buildProfile(context, state);
        },
      ),
    );
  }

  Widget _buildProfile(BuildContext context, ProfileState state) {
    final user = state.user!;
    return NestedScrollView(
      headerSliverBuilder: (context, _) => [
        SliverAppBar(
          backgroundColor: Colors.black,
          pinned: true,
          expandedHeight: 0,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(user.username, style: AppTextStyles.headlineMedium),
              if (user.isVerified)
                const Padding(
                  padding: EdgeInsets.only(left: 4),
                  child:
                      Icon(Icons.verified, color: AppColors.primary, size: 18),
                ),
            ],
          ),
          actions: [
            if (state.isCurrentUser)
              IconButton(
                icon: const Icon(Icons.menu, color: Colors.white),
                onPressed: () => _showSettingsSheet(context),
              ),
          ],
        ),
        SliverToBoxAdapter(child: _buildHeader(context, state)),
        SliverPersistentHeader(
          pinned: true,
          delegate: _TabBarDelegate(
            TabBar(
              controller: _tabCtrl,
              indicatorColor: Colors.white,
              indicatorWeight: 1.5,
              labelColor: Colors.white,
              unselectedLabelColor: AppColors.textSecondary,
              tabs: const [
                Tab(icon: Icon(Icons.grid_on, size: 22)),
                Tab(icon: Icon(Icons.favorite_border, size: 22)),
              ],
            ),
          ),
        ),
      ],
      body: TabBarView(
        controller: _tabCtrl,
        children: [
          _buildVideoGrid(state.videos),
          _buildVideoGrid(state.likedVideos),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, ProfileState state) {
    final user = state.user!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        children: [
          // Avatar
          AppAvatar(
                  imageUrl: user.avatarUrl,
                  radius: 44,
                  showBorder: user.isVerified)
              .animate()
              .scale(duration: 400.ms, curve: Curves.elasticOut),
          const SizedBox(height: 12),
          Text(user.displayName, style: AppTextStyles.headlineMedium)
              .animate()
              .fadeIn(delay: 100.ms),
          const SizedBox(height: 20),

          // Stats row
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildStatItem(
                  AppUtils.formatCount(user.followingCount), 'Following'),
              _buildStatDivider(),
              _buildStatItem(
                  AppUtils.formatCount(user.followersCount), 'Followers'),
              _buildStatDivider(),
              _buildStatItem(AppUtils.formatCount(user.likesCount), 'Likes'),
            ],
          ).animate().fadeIn(delay: 150.ms),
          const SizedBox(height: 16),

          // Bio
          if (user.bio != null && user.bio!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Text(user.bio!,
                  style: AppTextStyles.bodyMedium,
                  textAlign: TextAlign.center,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis),
            ).animate().fadeIn(delay: 200.ms),

          // Action buttons
          _buildActionButtons(context, state),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context, ProfileState state) {
    if (state.isCurrentUser) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 160,
            height: 36,
            child: OutlinedButton(
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BlocProvider.value(
                      value: context.read<ProfileBloc>(),
                      child: const EditProfilePage(),
                    ),
                  )),
              child: const Text('Edit profile'),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 40,
            height: 36,
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(padding: EdgeInsets.zero),
              child: const Icon(Icons.bookmark_border,
                  size: 18, color: Colors.white),
            ),
          ),
        ],
      ).animate().fadeIn(delay: 250.ms);
    }

    // Other user
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 140,
          height: 36,
          child: ElevatedButton(
            onPressed: () => context
                .read<ProfileBloc>()
                .add(ToggleFollowEvent(state.user!.id)),
            style: ElevatedButton.styleFrom(
              backgroundColor: state.user!.isFollowing
                  ? Colors.transparent
                  : AppColors.primary,
              side: state.user!.isFollowing
                  ? const BorderSide(color: AppColors.border)
                  : null,
            ),
            child: Text(state.user!.isFollowing ? 'Following' : 'Follow',
                style: const TextStyle(color: Colors.white)),
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: 40,
          height: 36,
          child: OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(padding: EdgeInsets.zero),
            child: const Icon(Icons.message_outlined,
                size: 16, color: Colors.white),
          ),
        ),
      ],
    ).animate().fadeIn(delay: 250.ms);
  }

  Widget _buildVideoGrid(List<VideoEntity> videos) {
    if (videos.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.videocam_off_outlined,
                size: 56, color: AppColors.textSecondary),
            const SizedBox(height: 12),
            const Text('No videos yet', style: AppTextStyles.bodyMedium),
          ],
        ),
      );
    }
    return GridView.builder(
      padding: const EdgeInsets.all(1),
      itemCount: videos.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 1.5,
        mainAxisSpacing: 1.5,
        childAspectRatio: 9 / 16,
      ),
      itemBuilder: (context, i) {
        final v = videos[i];
        return GestureDetector(
          onTap: () {},
          child: Stack(
            fit: StackFit.expand,
            children: [
              v.thumbnailUrl != null
                  ? CachedNetworkImage(
                      imageUrl: '${v.thumbnailUrl!}?sig=p$i',
                      fit: BoxFit.cover,
                      placeholder: (_, __) =>
                          Container(color: AppColors.shimmerBase),
                      errorWidget: (_, __, ___) =>
                          Container(color: AppColors.shimmerBase),
                    )
                  : Container(color: AppColors.shimmerBase),
              Positioned(
                bottom: 4,
                left: 4,
                child: Row(
                  children: [
                    const Icon(Icons.play_arrow,
                        color: Colors.white70, size: 13),
                    const SizedBox(width: 2),
                    Text(AppUtils.formatCount(v.viewsCount),
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            shadows: [
                              Shadow(blurRadius: 4, color: Colors.black)
                            ])),
                  ],
                ),
              ),
            ],
          ),
        ).animate().fadeIn(delay: Duration(milliseconds: 50 * i));
      },
    );
  }

  Widget _buildStatItem(String count, String label) => Column(
        children: [
          Text(count, style: AppTextStyles.headlineSmall),
          const SizedBox(height: 2),
          Text(label,
              style: AppTextStyles.bodySmall
                  .copyWith(color: AppColors.textSecondary)),
        ],
      );

  Widget _buildStatDivider() => Container(
        height: 30,
        width: 1,
        margin: const EdgeInsets.symmetric(horizontal: 20),
        color: AppColors.divider,
      );

  Widget _buildLoading() => const Center(
        child: CircularProgressIndicator(color: AppColors.primary),
      );

  void _showSettingsSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.backgroundSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                    color: AppColors.textHint,
                    borderRadius: BorderRadius.circular(2))),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.settings_outlined, color: Colors.white),
              title: const Text('Settings', style: AppTextStyles.bodyLarge),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.share_outlined, color: Colors.white),
              title:
                  const Text('Share profile', style: AppTextStyles.bodyLarge),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.logout, color: AppColors.error),
              title: const Text('Log out',
                  style: TextStyle(color: AppColors.error)),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;
  const _TabBarDelegate(this.tabBar);

  @override
  double get minExtent => tabBar.preferredSize.height;
  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(color: Colors.black, child: tabBar);
  }

  @override
  bool shouldRebuild(_TabBarDelegate oldDelegate) => false;
}
