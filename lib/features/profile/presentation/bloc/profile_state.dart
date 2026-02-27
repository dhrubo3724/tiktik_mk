import 'package:equatable/equatable.dart';
import '../../../auth/domain/entities/user_entity.dart';
import '../../../feed/domain/entities/video_entity.dart';

enum ProfileStatus { initial, loading, success, failure }

class ProfileState extends Equatable {
  final ProfileStatus status;
  final UserEntity? user;
  final List<VideoEntity> videos;
  final List<VideoEntity> likedVideos;
  final String? errorMessage;
  final int currentTabIndex; // 0=Videos, 1=Liked
  final bool isCurrentUser;

  const ProfileState({
    this.status = ProfileStatus.initial,
    this.user,
    this.videos = const [],
    this.likedVideos = const [],
    this.errorMessage,
    this.currentTabIndex = 0,
    this.isCurrentUser = false,
  });

  ProfileState copyWith({
    ProfileStatus? status,
    UserEntity? user,
    List<VideoEntity>? videos,
    List<VideoEntity>? likedVideos,
    String? errorMessage,
    int? currentTabIndex,
    bool? isCurrentUser,
  }) {
    return ProfileState(
      status: status ?? this.status,
      user: user ?? this.user,
      videos: videos ?? this.videos,
      likedVideos: likedVideos ?? this.likedVideos,
      errorMessage: errorMessage ?? this.errorMessage,
      currentTabIndex: currentTabIndex ?? this.currentTabIndex,
      isCurrentUser: isCurrentUser ?? this.isCurrentUser,
    );
  }

  @override
  List<Object?> get props => [
    status,
    user,
    videos,
    likedVideos,
    errorMessage,
    currentTabIndex,
    isCurrentUser,
  ];
}
