import 'package:equatable/equatable.dart';
import '../../../auth/domain/entities/user_entity.dart';
import '../../../feed/domain/entities/video_entity.dart';

enum DiscoverStatus { initial, loading, success, failure }

class DiscoverState extends Equatable {
  final DiscoverStatus status;
  final List<VideoEntity> trendingVideos;
  final List<VideoEntity> searchVideoResults;
  final List<UserEntity> searchUserResults;
  final List<String> trendingHashtags;
  final String searchQuery;
  final bool isSearching;
  final String? errorMessage;

  const DiscoverState({
    this.status = DiscoverStatus.initial,
    this.trendingVideos = const [],
    this.searchVideoResults = const [],
    this.searchUserResults = const [],
    this.trendingHashtags = const [],
    this.searchQuery = '',
    this.isSearching = false,
    this.errorMessage,
  });

  DiscoverState copyWith({
    DiscoverStatus? status,
    List<VideoEntity>? trendingVideos,
    List<VideoEntity>? searchVideoResults,
    List<UserEntity>? searchUserResults,
    List<String>? trendingHashtags,
    String? searchQuery,
    bool? isSearching,
    String? errorMessage,
  }) {
    return DiscoverState(
      status: status ?? this.status,
      trendingVideos: trendingVideos ?? this.trendingVideos,
      searchVideoResults: searchVideoResults ?? this.searchVideoResults,
      searchUserResults: searchUserResults ?? this.searchUserResults,
      trendingHashtags: trendingHashtags ?? this.trendingHashtags,
      searchQuery: searchQuery ?? this.searchQuery,
      isSearching: isSearching ?? this.isSearching,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    trendingVideos,
    searchVideoResults,
    searchUserResults,
    trendingHashtags,
    searchQuery,
    isSearching,
    errorMessage,
  ];
}
