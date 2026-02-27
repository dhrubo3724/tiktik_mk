import 'package:equatable/equatable.dart';
import '../../domain/entities/video_entity.dart';

enum FeedStatus { initial, loading, success, failure }

class FeedState extends Equatable {
  final FeedStatus status;
  final List<VideoEntity> videos;
  final int currentIndex;
  final bool isPaused;
  final String? errorMessage;
  final bool isLoadingMore;
  final int currentTabIndex; // 0=Following, 1=ForYou
  final bool hasReachedMax;

  const FeedState({
    this.status = FeedStatus.initial,
    this.videos = const [],
    this.currentIndex = 0,
    this.isPaused = false,
    this.errorMessage,
    this.isLoadingMore = false,
    this.currentTabIndex = 1,
    this.hasReachedMax = false,
  });

  FeedState copyWith({
    FeedStatus? status,
    List<VideoEntity>? videos,
    int? currentIndex,
    bool? isPaused,
    String? errorMessage,
    bool? isLoadingMore,
    int? currentTabIndex,
    bool? hasReachedMax,
  }) {
    return FeedState(
      status: status ?? this.status,
      videos: videos ?? this.videos,
      currentIndex: currentIndex ?? this.currentIndex,
      isPaused: isPaused ?? this.isPaused,
      errorMessage: errorMessage ?? this.errorMessage,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      currentTabIndex: currentTabIndex ?? this.currentTabIndex,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    );
  }

  VideoEntity? get currentVideo =>
      videos.isNotEmpty && currentIndex < videos.length
      ? videos[currentIndex]
      : null;

  @override
  List<Object?> get props => [
    status,
    videos,
    currentIndex,
    isPaused,
    errorMessage,
    isLoadingMore,
    currentTabIndex,
    hasReachedMax,
  ];
}
