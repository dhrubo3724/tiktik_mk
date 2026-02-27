import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_utils.dart';
import '../../../../core/widgets/app_avatar.dart';
import '../../../../core/widgets/shimmer_widget.dart';
import '../bloc/discover_bloc.dart';
import '../bloc/discover_event.dart';
import '../bloc/discover_state.dart';

class DiscoverPage extends StatefulWidget {
  const DiscoverPage({super.key});

  @override
  State<DiscoverPage> createState() => _DiscoverPageState();
}

class _DiscoverPageState extends State<DiscoverPage> {
  final TextEditingController _searchCtrl = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    context.read<DiscoverBloc>().add(const LoadDiscoverEvent());
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: _buildAppBar(),
      body: BlocBuilder<DiscoverBloc, DiscoverState>(
        builder: (context, state) {
          if (state.isSearching) {
            return _buildSearchResults(state);
          }
          if (state.status == DiscoverStatus.loading) {
            return _buildLoadingGrid();
          }
          return _buildTrending(state);
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return PreferredSize(
      preferredSize: const Size.fromHeight(64),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: Container(
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.backgroundCard,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.border),
            ),
            child: TextField(
              controller: _searchCtrl,
              focusNode: _focusNode,
              style: AppTextStyles.bodyMedium,
              decoration: InputDecoration(
                hintText: 'Search accounts & videos',
                hintStyle:
                    const TextStyle(color: AppColors.textHint, fontSize: 14),
                prefixIcon: const Icon(Icons.search,
                    color: AppColors.textSecondary, size: 22),
                suffixIcon: BlocBuilder<DiscoverBloc, DiscoverState>(
                  builder: (context, state) {
                    if (!state.isSearching) return const SizedBox.shrink();
                    return IconButton(
                      icon: const Icon(Icons.close,
                          color: AppColors.textSecondary, size: 20),
                      onPressed: () {
                        _searchCtrl.clear();
                        _focusNode.unfocus();
                        context
                            .read<DiscoverBloc>()
                            .add(const ClearSearchEvent());
                      },
                    );
                  },
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 10),
              ),
              onChanged: (q) =>
                  context.read<DiscoverBloc>().add(SearchEvent(q)),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTrending(DiscoverState state) {
    return CustomScrollView(
      slivers: [
        // Trending Hashtags
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 20, 16, 12),
                child: Text('Trending hashtags',
                    style: AppTextStyles.headlineSmall),
              ),
              SizedBox(
                height: 38,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: state.trendingHashtags.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, i) {
                    final tag = state.trendingHashtags[i];
                    return GestureDetector(
                      onTap: () {
                        _searchCtrl.text = tag.replaceFirst('#', '');
                        context
                            .read<DiscoverBloc>()
                            .add(SelectHashtagEvent(tag));
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppColors.backgroundCard,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Text(tag,
                            style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 13,
                                fontWeight: FontWeight.w500)),
                      ),
                    )
                        .animate()
                        .fadeIn(delay: Duration(milliseconds: 50 * i))
                        .slideX(begin: 0.2, end: 0);
                  },
                ),
              ),
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 24, 16, 12),
                child:
                    Text('Trending videos', style: AppTextStyles.headlineSmall),
              ),
            ],
          ),
        ),
        // Trending Videos Grid
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (context, i) {
                if (i >= state.trendingVideos.length) return null;
                final video = state.trendingVideos[i];
                return GestureDetector(
                  onTap: () {},
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      video.thumbnailUrl != null
                          ? CachedNetworkImage(
                              imageUrl: '${video.thumbnailUrl!}?sig=$i',
                              fit: BoxFit.cover,
                              placeholder: (_, __) =>
                                  Container(color: AppColors.shimmerBase),
                              errorWidget: (_, __, ___) =>
                                  Container(color: AppColors.shimmerBase),
                            )
                          : Container(color: AppColors.shimmerBase),
                      Positioned(
                        bottom: 4,
                        left: 6,
                        child: Row(
                          children: [
                            const Icon(Icons.play_arrow,
                                color: Colors.white70, size: 14),
                            const SizedBox(width: 2),
                            Text(AppUtils.formatCount(video.viewsCount),
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    shadows: [
                                      Shadow(blurRadius: 4, color: Colors.black)
                                    ])),
                          ],
                        ),
                      ),
                    ],
                  ),
                ).animate().fadeIn(delay: Duration(milliseconds: 60 * i));
              },
              childCount: state.trendingVideos.length,
            ),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 9 / 16,
              crossAxisSpacing: 2,
              mainAxisSpacing: 2,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchResults(DiscoverState state) {
    final hasResults = state.searchVideoResults.isNotEmpty ||
        state.searchUserResults.isNotEmpty;
    if (!hasResults && state.searchQuery.isNotEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.search_off,
                size: 64, color: AppColors.textSecondary),
            const SizedBox(height: 16),
            Text('No results for "${state.searchQuery}"',
                style: AppTextStyles.bodyMedium
                    .copyWith(color: AppColors.textSecondary)),
          ],
        ).animate().fadeIn(),
      );
    }

    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 8),
      children: [
        if (state.searchUserResults.isNotEmpty) ...[
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Text('Accounts', style: AppTextStyles.headlineSmall),
          ),
          ...state.searchUserResults.map((user) => ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                leading: AppAvatar(imageUrl: user.avatarUrl, radius: 24),
                title: Row(
                  children: [
                    Text(user.username, style: AppTextStyles.username),
                    if (user.isVerified)
                      const Padding(
                        padding: EdgeInsets.only(left: 4),
                        child: Icon(Icons.verified,
                            color: AppColors.primary, size: 14),
                      ),
                  ],
                ),
                subtitle: Text(user.displayName,
                    style: AppTextStyles.bodySmall
                        .copyWith(color: AppColors.textSecondary)),
                trailing: Text(AppUtils.formatCount(user.followersCount),
                    style: AppTextStyles.bodySmall),
              ).animate().fadeIn().slideX(begin: 0.1, end: 0)),
        ],
        if (state.searchVideoResults.isNotEmpty) ...[
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 20, 16, 12),
            child: Text('Videos', style: AppTextStyles.headlineSmall),
          ),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 2),
            itemCount: state.searchVideoResults.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 9 / 16,
              crossAxisSpacing: 2,
              mainAxisSpacing: 2,
            ),
            itemBuilder: (context, i) {
              final video = state.searchVideoResults[i];
              return Stack(
                fit: StackFit.expand,
                children: [
                  if (video.thumbnailUrl != null)
                    CachedNetworkImage(
                      imageUrl: '${video.thumbnailUrl!}?sig=s$i',
                      fit: BoxFit.cover,
                      placeholder: (_, __) =>
                          Container(color: AppColors.shimmerBase),
                      errorWidget: (_, __, ___) =>
                          Container(color: AppColors.shimmerBase),
                    ),
                  Positioned(
                    bottom: 4,
                    left: 6,
                    child: Text(AppUtils.formatCount(video.viewsCount),
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w600)),
                  ),
                ],
              ).animate().fadeIn(delay: Duration(milliseconds: 60 * i));
            },
          ),
        ],
      ],
    );
  }

  Widget _buildLoadingGrid() {
    return GridView.builder(
      padding: const EdgeInsets.all(2),
      itemCount: 8,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 9 / 16,
        crossAxisSpacing: 2,
        mainAxisSpacing: 2,
      ),
      itemBuilder: (_, __) => ShimmerWidget(
        width: double.infinity,
        height: double.infinity,
        borderRadius: BorderRadius.zero,
      ),
    );
  }
}
