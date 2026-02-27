import 'package:equatable/equatable.dart';
import '../../../auth/domain/entities/user_entity.dart';

class VideoEntity extends Equatable {
  final String id;
  final String videoUrl;
  final String? thumbnailUrl;
  final String description;
  final List<String> tags;
  final String audioName;
  final String? audioArtist;
  final UserEntity author;
  final int likesCount;
  final int commentsCount;
  final int sharesCount;
  final int bookmarksCount;
  final int viewsCount;
  final bool isLiked;
  final bool isBookmarked;
  final bool isFollowingAuthor;
  final DateTime createdAt;
  final Duration duration;
  final bool isAd;

  const VideoEntity({
    required this.id,
    required this.videoUrl,
    this.thumbnailUrl,
    required this.description,
    this.tags = const [],
    required this.audioName,
    this.audioArtist,
    required this.author,
    this.likesCount = 0,
    this.commentsCount = 0,
    this.sharesCount = 0,
    this.bookmarksCount = 0,
    this.viewsCount = 0,
    this.isLiked = false,
    this.isBookmarked = false,
    this.isFollowingAuthor = false,
    required this.createdAt,
    this.duration = const Duration(seconds: 30),
    this.isAd = false,
  });

  VideoEntity copyWith({
    String? id,
    String? videoUrl,
    String? thumbnailUrl,
    String? description,
    List<String>? tags,
    String? audioName,
    String? audioArtist,
    UserEntity? author,
    int? likesCount,
    int? commentsCount,
    int? sharesCount,
    int? bookmarksCount,
    int? viewsCount,
    bool? isLiked,
    bool? isBookmarked,
    bool? isFollowingAuthor,
    DateTime? createdAt,
    Duration? duration,
    bool? isAd,
  }) {
    return VideoEntity(
      id: id ?? this.id,
      videoUrl: videoUrl ?? this.videoUrl,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      description: description ?? this.description,
      tags: tags ?? this.tags,
      audioName: audioName ?? this.audioName,
      audioArtist: audioArtist ?? this.audioArtist,
      author: author ?? this.author,
      likesCount: likesCount ?? this.likesCount,
      commentsCount: commentsCount ?? this.commentsCount,
      sharesCount: sharesCount ?? this.sharesCount,
      bookmarksCount: bookmarksCount ?? this.bookmarksCount,
      viewsCount: viewsCount ?? this.viewsCount,
      isLiked: isLiked ?? this.isLiked,
      isBookmarked: isBookmarked ?? this.isBookmarked,
      isFollowingAuthor: isFollowingAuthor ?? this.isFollowingAuthor,
      createdAt: createdAt ?? this.createdAt,
      duration: duration ?? this.duration,
      isAd: isAd ?? this.isAd,
    );
  }

  @override
  List<Object?> get props => [
    id,
    videoUrl,
    thumbnailUrl,
    description,
    tags,
    audioName,
    audioArtist,
    author,
    likesCount,
    commentsCount,
    sharesCount,
    bookmarksCount,
    viewsCount,
    isLiked,
    isBookmarked,
    isFollowingAuthor,
    createdAt,
    duration,
    isAd,
  ];
}
