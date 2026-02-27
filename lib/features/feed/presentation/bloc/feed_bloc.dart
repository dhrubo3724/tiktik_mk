import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/mock_data_source.dart';
import 'feed_event.dart';
import 'feed_state.dart';

class FeedBloc extends Bloc<FeedEvent, FeedState> {
  final MockDataSource _dataSource;

  FeedBloc({MockDataSource? dataSource})
    : _dataSource = dataSource ?? MockDataSource(),
      super(const FeedState()) {
    on<LoadVideosEvent>(_onLoadVideos);
    on<LoadMoreVideosEvent>(_onLoadMoreVideos);
    on<ToggleLikeEvent>(_onToggleLike);
    on<ToggleBookmarkEvent>(_onToggleBookmark);
    on<ToggleFollowFromFeedEvent>(_onToggleFollow);
    on<ChangeVideoEvent>(_onChangeVideo);
    on<TogglePauseEvent>(_onTogglePause);
    on<ShareVideoEvent>(_onShareVideo);
    on<SwitchFeedTabEvent>(_onSwitchFeedTab);
  }

  Future<void> _onLoadVideos(
    LoadVideosEvent event,
    Emitter<FeedState> emit,
  ) async {
    emit(state.copyWith(status: FeedStatus.loading));
    await Future.delayed(const Duration(milliseconds: 800));
    try {
      final videos = _dataSource.videos;
      emit(
        state.copyWith(
          status: FeedStatus.success,
          videos: videos,
          currentIndex: 0,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: FeedStatus.failure, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onLoadMoreVideos(
    LoadMoreVideosEvent event,
    Emitter<FeedState> emit,
  ) async {
    if (state.isLoadingMore || state.hasReachedMax) return;
    emit(state.copyWith(isLoadingMore: true));
    await Future.delayed(const Duration(milliseconds: 500));
    // Simulate loading more by cycling through existing videos
    final moreVideos = _dataSource.videos
        .map(
          (v) => v.copyWith(
            id: '${v.id}_more_${DateTime.now().millisecondsSinceEpoch}',
          ),
        )
        .toList();
    emit(
      state.copyWith(
        videos: [...state.videos, ...moreVideos],
        isLoadingMore: false,
      ),
    );
  }

  void _onToggleLike(ToggleLikeEvent event, Emitter<FeedState> emit) {
    try {
      final updated = _dataSource.toggleLike(event.videoId);
      final videos = state.videos
          .map((v) => v.id == event.videoId ? updated : v)
          .toList();
      emit(state.copyWith(videos: videos));
    } catch (_) {}
  }

  void _onToggleBookmark(ToggleBookmarkEvent event, Emitter<FeedState> emit) {
    try {
      final updated = _dataSource.toggleBookmark(event.videoId);
      final videos = state.videos
          .map((v) => v.id == event.videoId ? updated : v)
          .toList();
      emit(state.copyWith(videos: videos));
    } catch (_) {}
  }

  void _onToggleFollow(
    ToggleFollowFromFeedEvent event,
    Emitter<FeedState> emit,
  ) {
    try {
      _dataSource.toggleFollow(event.userId);
      // Update video author in feed
      final videos = state.videos.map((v) {
        if (v.author.id == event.userId) {
          return v.copyWith(
            author: v.author.copyWith(isFollowing: !v.author.isFollowing),
          );
        }
        return v;
      }).toList();
      emit(state.copyWith(videos: videos));
    } catch (_) {}
  }

  void _onChangeVideo(ChangeVideoEvent event, Emitter<FeedState> emit) {
    emit(state.copyWith(currentIndex: event.index, isPaused: false));
    // Load more when near end
    if (event.index >= state.videos.length - 2) {
      add(const LoadMoreVideosEvent());
    }
  }

  void _onTogglePause(TogglePauseEvent event, Emitter<FeedState> emit) {
    emit(state.copyWith(isPaused: !state.isPaused));
  }

  void _onShareVideo(ShareVideoEvent event, Emitter<FeedState> emit) {
    // Share functionality - update share count
    final videos = state.videos.map((v) {
      if (v.id == event.videoId) {
        return v.copyWith(sharesCount: v.sharesCount + 1);
      }
      return v;
    }).toList();
    emit(state.copyWith(videos: videos));
  }

  void _onSwitchFeedTab(SwitchFeedTabEvent event, Emitter<FeedState> emit) {
    emit(state.copyWith(currentTabIndex: event.tabIndex));
    add(const LoadVideosEvent());
  }
}
