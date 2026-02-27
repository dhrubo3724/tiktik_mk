import 'package:equatable/equatable.dart';

abstract class FeedEvent extends Equatable {
  const FeedEvent();
  @override
  List<Object?> get props => [];
}

class LoadVideosEvent extends FeedEvent {
  const LoadVideosEvent();
}

class LoadMoreVideosEvent extends FeedEvent {
  const LoadMoreVideosEvent();
}

class ToggleLikeEvent extends FeedEvent {
  final String videoId;
  const ToggleLikeEvent(this.videoId);
  @override
  List<Object?> get props => [videoId];
}

class ToggleBookmarkEvent extends FeedEvent {
  final String videoId;
  const ToggleBookmarkEvent(this.videoId);
  @override
  List<Object?> get props => [videoId];
}

class ToggleFollowFromFeedEvent extends FeedEvent {
  final String userId;
  const ToggleFollowFromFeedEvent(this.userId);
  @override
  List<Object?> get props => [userId];
}

class ChangeVideoEvent extends FeedEvent {
  final int index;
  const ChangeVideoEvent(this.index);
  @override
  List<Object?> get props => [index];
}

class TogglePauseEvent extends FeedEvent {
  const TogglePauseEvent();
}

class ShareVideoEvent extends FeedEvent {
  final String videoId;
  const ShareVideoEvent(this.videoId);
  @override
  List<Object?> get props => [videoId];
}

class SwitchFeedTabEvent extends FeedEvent {
  final int tabIndex; // 0=Following, 1=ForYou
  const SwitchFeedTabEvent(this.tabIndex);
  @override
  List<Object?> get props => [tabIndex];
}
