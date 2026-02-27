import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:video_player/video_player.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_utils.dart';
import '../../../../core/widgets/app_avatar.dart';
import '../../../../core/widgets/shimmer_widget.dart';
import '../../../comments/presentation/bloc/comments_bloc.dart';
import '../../../comments/presentation/bloc/comments_event.dart';
import '../../../comments/presentation/pages/comments_sheet.dart';
import '../../domain/entities/video_entity.dart';
import '../bloc/feed_bloc.dart';
import '../bloc/feed_event.dart';
import '../bloc/feed_state.dart';

class FeedPage extends StatefulWidget {
  const FeedPage({super.key});

  @override
  State<FeedPage> createState() => _FeedPageState();
}

class _FeedPageState extends State<FeedPage> {
  final PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();
    context.read<FeedBloc>().add(const LoadVideosEvent());
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: _buildAppBar(context),
      body: BlocBuilder<FeedBloc, FeedState>(
        builder: (context, state) {
          if (state.status == FeedStatus.loading && state.videos.isEmpty) {
            return const VideoFeedShimmer();
          }
          if (state.status == FeedStatus.failure) {
            return _buildError(context);
          }
          return _buildVideoFeed(context, state);
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      title: BlocBuilder<FeedBloc, FeedState>(
        builder: (context, state) {
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _TabLabel(
                label: 'Following',
                isActive: state.currentTabIndex == 0,
                onTap: () =>
                    context.read<FeedBloc>().add(const SwitchFeedTabEvent(0)),
              ),
              const SizedBox(width: 24),
              _TabLabel(
                label: '✨ For You',
                isActive: state.currentTabIndex == 1,
                onTap: () =>
                    context.read<FeedBloc>().add(const SwitchFeedTabEvent(1)),
              ),
            ],
          );
        },
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.live_tv_outlined, color: Colors.white),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildVideoFeed(BuildContext context, FeedState state) {
    return PageView.builder(
      controller: _pageController,
      scrollDirection: Axis.vertical,
      itemCount: state.videos.length + (state.isLoadingMore ? 1 : 0),
      onPageChanged: (index) {
        context.read<FeedBloc>().add(ChangeVideoEvent(index));
      },
      itemBuilder: (context, index) {
        if (index >= state.videos.length) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        }
        final video = state.videos[index];
        final isActive = state.currentIndex == index;
        return VideoPlayerItem(
          video: video,
          isActive: isActive,
          isPaused: state.isPaused && isActive,
          onLike: () => context.read<FeedBloc>().add(ToggleLikeEvent(video.id)),
          onBookmark: () =>
              context.read<FeedBloc>().add(ToggleBookmarkEvent(video.id)),
          onFollow: () => context
              .read<FeedBloc>()
              .add(ToggleFollowFromFeedEvent(video.author.id)),
          onComment: () => _openComments(context, video),
          onShare: () =>
              context.read<FeedBloc>().add(ShareVideoEvent(video.id)),
          onTap: () => context.read<FeedBloc>().add(const TogglePauseEvent()),
        );
      },
    );
  }

  void _openComments(BuildContext context, VideoEntity video) {
    context.read<CommentsBloc>().add(LoadCommentsEvent(video.id));
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BlocProvider.value(
        value: context.read<CommentsBloc>(),
        child: CommentsSheet(video: video),
      ),
    );
  }

  Widget _buildError(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ShaderMask(
            shaderCallback: (b) => AppColors.brandGradient.createShader(b),
            child:
                const Icon(Icons.error_outline, color: Colors.white, size: 56),
          ),
          const SizedBox(height: 16),
          const Text('Oops! Could not load content',
              style: AppTextStyles.headlineSmall),
          const SizedBox(height: 6),
          const Text('Check your connection and try again',
              style: AppTextStyles.bodySmall),
          const SizedBox(height: 20),
          _GradientButton(
            label: 'Retry',
            onTap: () => context.read<FeedBloc>().add(const LoadVideosEvent()),
          ),
        ],
      ),
    );
  }
}

// ── Gradient tab label ────────────────────────────────────────────────────────
class _TabLabel extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _TabLabel(
      {required this.label, required this.isActive, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 200),
            style: AppTextStyles.headlineSmall.copyWith(
              color: isActive ? Colors.white : Colors.white38,
              fontWeight: isActive ? FontWeight.w800 : FontWeight.w500,
              fontSize: isActive ? 16 : 14,
            ),
            child: Text(label),
          ),
          const SizedBox(height: 3),
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            height: 2.5,
            width: isActive ? 28 : 0,
            decoration: BoxDecoration(
              gradient: isActive ? AppColors.brandGradient : null,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Gradient button ───────────────────────────────────────────────────────────
class _GradientButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _GradientButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 13),
        decoration: BoxDecoration(
          gradient: AppColors.brandGradient,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.4),
              blurRadius: 18,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Text(label,
            style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 15)),
      ),
    );
  }
}

// ── VideoPlayerItem ───────────────────────────────────────────────────────────
class VideoPlayerItem extends StatefulWidget {
  final VideoEntity video;
  final bool isActive;
  final bool isPaused;
  final VoidCallback onLike;
  final VoidCallback onBookmark;
  final VoidCallback onFollow;
  final VoidCallback onComment;
  final VoidCallback onShare;
  final VoidCallback onTap;

  const VideoPlayerItem({
    super.key,
    required this.video,
    required this.isActive,
    required this.isPaused,
    required this.onLike,
    required this.onBookmark,
    required this.onFollow,
    required this.onComment,
    required this.onShare,
    required this.onTap,
  });

  @override
  State<VideoPlayerItem> createState() => _VideoPlayerItemState();
}

class _VideoPlayerItemState extends State<VideoPlayerItem>
    with SingleTickerProviderStateMixin {
  VideoPlayerController? _controller;
  bool _isInitialized = false;
  bool _showPauseIcon = false;
  late AnimationController _likeAnimController;
  bool _showLikeAnimation = false;
  Timer? _pauseIconTimer;

  @override
  void initState() {
    super.initState();
    _likeAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    if (widget.isActive) _initVideo();
  }

  @override
  void didUpdateWidget(VideoPlayerItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive && !oldWidget.isActive) {
      _initVideo();
    } else if (!widget.isActive && oldWidget.isActive) {
      _controller?.pause();
    }
    if (widget.isActive && _isInitialized) {
      widget.isPaused ? _controller?.pause() : _controller?.play();
    }
  }

  Future<void> _initVideo() async {
    if (_controller != null) {
      _controller?.play();
      return;
    }
    _controller =
        VideoPlayerController.networkUrl(Uri.parse(widget.video.videoUrl));
    try {
      await _controller!.initialize();
      if (!mounted) return;
      setState(() => _isInitialized = true);
      _controller!
        ..setLooping(true)
        ..play();
    } catch (_) {
      if (mounted) setState(() => _isInitialized = false);
    }
  }

  void _handleDoubleTap() {
    if (!widget.video.isLiked) widget.onLike();
    setState(() => _showLikeAnimation = true);
    _likeAnimController.forward(from: 0).then((_) {
      if (mounted) setState(() => _showLikeAnimation = false);
    });
  }

  void _handleTap() {
    widget.onTap();
    setState(() => _showPauseIcon = true);
    _pauseIconTimer?.cancel();
    _pauseIconTimer = Timer(const Duration(milliseconds: 900), () {
      if (mounted) setState(() => _showPauseIcon = false);
    });
  }

  @override
  void dispose() {
    _pauseIconTimer?.cancel();
    _likeAnimController.dispose();
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _handleTap,
      onDoubleTap: _handleDoubleTap,
      child: Stack(
        fit: StackFit.expand,
        children: [
          _buildVideoOrThumbnail(),
          // Multi-stop gradient overlay
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  Color(0x28000000),
                  Color(0xCC000000),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0.3, 0.65, 1.0],
              ),
            ),
          ),
          // Subtle top gradient for AppBar readability
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0x88000000), Colors.transparent],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: SizedBox(height: 100),
            ),
          ),
          // Pause icon
          if (_showPauseIcon)
            Center(
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 200),
                opacity: _showPauseIcon ? 1 : 0,
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: AppColors.brandGradient,
                    borderRadius: BorderRadius.circular(50),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.5),
                        blurRadius: 24,
                      ),
                    ],
                  ),
                  child: Icon(
                    widget.isPaused
                        ? Icons.play_arrow_rounded
                        : Icons.pause_rounded,
                    color: Colors.white,
                    size: 48,
                  ),
                ),
              ).animate().scale(duration: 200.ms, curve: Curves.easeOut),
            ),
          // Double-tap like burst
          if (_showLikeAnimation)
            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Icon(Icons.favorite,
                          color: AppColors.like.withValues(alpha: 0.3),
                          size: 160)
                      .animate(controller: _likeAnimController)
                      .scale(
                          begin: const Offset(0.3, 0.3),
                          end: const Offset(1.6, 1.6))
                      .fadeOut(delay: 200.ms, duration: 400.ms),
                  Icon(Icons.favorite, color: AppColors.like, size: 100)
                      .animate(controller: _likeAnimController)
                      .scale(
                          begin: const Offset(0.5, 0.5),
                          end: const Offset(1.3, 1.3))
                      .fadeOut(delay: 300.ms, duration: 300.ms),
                ],
              ),
            ),
          // Bottom content (username, description, audio)
          Positioned(
            left: 0,
            right: 80,
            bottom: 0,
            child: _buildBottomContent(),
          ),
          // Right action column
          Positioned(right: 8, bottom: 90, child: _buildRightActions()),
          // Gradient progress bar
          Positioned(bottom: 0, left: 0, right: 0, child: _buildProgressBar()),
        ],
      ),
    );
  }

  Widget _buildVideoOrThumbnail() {
    if (_isInitialized && _controller != null) {
      return FittedBox(
        fit: BoxFit.cover,
        child: SizedBox(
          width: _controller!.value.size.width,
          height: _controller!.value.size.height,
          child: VideoPlayer(_controller!),
        ),
      );
    }
    return widget.video.thumbnailUrl != null
        ? Image.network(
            widget.video.thumbnailUrl!,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              decoration: const BoxDecoration(gradient: AppColors.lavenderGlow),
            ),
          )
        : Container(
            decoration: const BoxDecoration(gradient: AppColors.lavenderGlow));
  }

  Widget _buildBottomContent() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Username row
          Row(
            children: [
              ShaderMask(
                shaderCallback: (b) => AppColors.brandGradient.createShader(b),
                child: Text(
                  '@${widget.video.author.username}',
                  style: AppTextStyles.username.copyWith(color: Colors.white),
                ),
              ),
              if (widget.video.author.isVerified)
                const Padding(
                  padding: EdgeInsets.only(left: 4),
                  child:
                      Icon(Icons.verified, color: AppColors.primary, size: 15),
                ),
              const SizedBox(width: 10),
              if (!widget.video.author.isFollowing)
                GestureDetector(
                  onTap: widget.onFollow,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      gradient: AppColors.brandGradient,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Follow',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          // Description
          Text(
            widget.video.description,
            style: AppTextStyles.bodyMedium.copyWith(
              height: 1.5,
              color: const Color(0xFFEEEEEE),
              shadows: const [Shadow(blurRadius: 8, color: Colors.black)],
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 10),
          // Hashtags
          if (widget.video.tags.isNotEmpty)
            Wrap(
              spacing: 6,
              children: widget.video.tags
                  .take(3)
                  .map((tag) => Text(
                        '#$tag ',
                        style: AppTextStyles.hashtag.copyWith(
                          shadows: const [
                            Shadow(blurRadius: 8, color: Colors.black)
                          ],
                        ),
                      ))
                  .toList(),
            ),
          const SizedBox(height: 8),
          // Audio bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.45),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    gradient: AppColors.brandGradient,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.music_note,
                      color: Colors.white, size: 9),
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    '${widget.video.audioName}${widget.video.audioArtist != null ? ' — ${widget.video.audioArtist}' : ''}',
                    style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 11,
                        fontWeight: FontWeight.w500),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRightActions() {
    return Column(
      children: [
        // Avatar
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: AppColors.brandGradient,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.4),
                    blurRadius: 12,
                    spreadRadius: 2,
                  ),
                ],
              ),
              padding: const EdgeInsets.all(2),
              child: AppAvatar(
                  imageUrl: widget.video.author.avatarUrl, radius: 22),
            ),
            Positioned(
              bottom: -10,
              left: 0,
              right: 0,
              child: GestureDetector(
                onTap: widget.onFollow,
                child: Center(
                  child: Container(
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      gradient: widget.video.author.isFollowing
                          ? null
                          : AppColors.brandGradient,
                      color:
                          widget.video.author.isFollowing ? Colors.white : null,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      widget.video.author.isFollowing ? Icons.check : Icons.add,
                      color: widget.video.author.isFollowing
                          ? AppColors.primary
                          : Colors.white,
                      size: 14,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 28),
        _ActionButton(
          icon: widget.video.isLiked ? Icons.favorite : Icons.favorite_border,
          iconColor: widget.video.isLiked ? AppColors.like : Colors.white,
          label: AppUtils.formatCount(widget.video.likesCount),
          onTap: widget.onLike,
          isAnimated: widget.video.isLiked,
          isGlowing: widget.video.isLiked,
        ),
        const SizedBox(height: 18),
        _ActionButton(
          icon: Icons.chat_bubble_rounded,
          label: AppUtils.formatCount(widget.video.commentsCount),
          onTap: widget.onComment,
        ),
        const SizedBox(height: 18),
        _ActionButton(
          icon: widget.video.isBookmarked
              ? Icons.bookmark
              : Icons.bookmark_border,
          iconColor:
              widget.video.isBookmarked ? AppColors.bookmark : Colors.white,
          label: AppUtils.formatCount(widget.video.bookmarksCount),
          onTap: widget.onBookmark,
          isAnimated: widget.video.isBookmarked,
        ),
        const SizedBox(height: 18),
        _ActionButton(
          icon: Icons.reply_rounded,
          label: AppUtils.formatCount(widget.video.sharesCount),
          onTap: widget.onShare,
          iconFlip: true,
        ),
        const SizedBox(height: 18),
        _SpinningMusicDisc(audioUrl: widget.video.author.avatarUrl),
      ],
    );
  }

  Widget _buildProgressBar() {
    if (!_isInitialized || _controller == null) return const SizedBox.shrink();
    return ValueListenableBuilder(
      valueListenable: _controller!,
      builder: (context, value, child) {
        final duration = value.duration.inMilliseconds;
        final position = value.position.inMilliseconds;
        final progress = duration > 0 ? position / duration : 0.0;
        return Container(
          height: 2.5,
          decoration: BoxDecoration(color: Colors.white12),
          child: FractionallySizedBox(
            widthFactor: progress.clamp(0.0, 1.0),
            alignment: Alignment.centerLeft,
            child: Container(
              decoration: BoxDecoration(
                gradient: AppColors.brandGradient,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        );
      },
    );
  }
}

// ── Action Button ─────────────────────────────────────────────────────────────
class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color iconColor;
  final bool isAnimated;
  final bool iconFlip;
  final bool isGlowing;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.iconColor = Colors.white,
    this.isAnimated = false,
    this.iconFlip = false,
    this.isGlowing = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Transform.flip(
            flipX: iconFlip,
            child: isGlowing
                ? ShaderMask(
                    shaderCallback: (b) =>
                        AppColors.glamGradient.createShader(b),
                    child: Icon(icon, color: Colors.white, size: 34)
                        .animate(target: isAnimated ? 1 : 0)
                        .scale(
                            begin: const Offset(1, 1),
                            end: const Offset(1.25, 1.25),
                            duration: 150.ms)
                        .then()
                        .scale(
                            begin: const Offset(1.25, 1.25),
                            end: const Offset(1, 1),
                            duration: 150.ms),
                  )
                : Icon(icon, color: iconColor, size: 34)
                    .animate(target: isAnimated ? 1 : 0)
                    .scale(
                        begin: const Offset(1, 1),
                        end: const Offset(1.2, 1.2),
                        duration: 150.ms)
                    .then()
                    .scale(
                        begin: const Offset(1.2, 1.2),
                        end: const Offset(1, 1),
                        duration: 150.ms),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: AppTextStyles.count.copyWith(
              shadows: const [Shadow(blurRadius: 4, color: Colors.black)],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Spinning Music Disc ───────────────────────────────────────────────────────
class _SpinningMusicDisc extends StatefulWidget {
  final String? audioUrl;
  const _SpinningMusicDisc({this.audioUrl});

  @override
  State<_SpinningMusicDisc> createState() => _SpinningMusicDiscState();
}

class _SpinningMusicDiscState extends State<_SpinningMusicDisc>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _controller,
      child: Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: AppColors.brandGradient,
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.5),
              blurRadius: 14,
            ),
          ],
        ),
        padding: const EdgeInsets.all(4),
        child: ClipOval(
          child: widget.audioUrl != null
              ? Image.network(
                  widget.audioUrl!,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const Icon(Icons.music_note,
                      color: Colors.white, size: 20),
                )
              : const Icon(Icons.music_note, color: Colors.white, size: 20),
        ),
      ),
    );
  }
}
