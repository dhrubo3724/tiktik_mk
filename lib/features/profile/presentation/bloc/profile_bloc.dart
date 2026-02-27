import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/mock_data_source.dart';
import 'profile_event.dart';
import 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final MockDataSource _dataSource;

  ProfileBloc({MockDataSource? dataSource})
    : _dataSource = dataSource ?? MockDataSource(),
      super(const ProfileState()) {
    on<LoadProfileEvent>(_onLoadProfile);
    on<LoadCurrentUserProfileEvent>(_onLoadCurrentUserProfile);
    on<ToggleFollowEvent>(_onToggleFollow);
    on<UpdateProfileEvent>(_onUpdateProfile);
    on<SwitchProfileTabEvent>(_onSwitchProfileTab);
  }

  Future<void> _onLoadProfile(
    LoadProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(status: ProfileStatus.loading));
    await Future.delayed(const Duration(milliseconds: 600));
    final user = _dataSource.getUserById(event.userId);
    if (user == null) {
      emit(
        state.copyWith(
          status: ProfileStatus.failure,
          errorMessage: 'User not found',
        ),
      );
      return;
    }
    final videos = _dataSource.getVideosByUserId(event.userId);
    final likedVideos = _dataSource.getLikedVideosByUserId(event.userId);
    final isCurrentUser = event.userId == _dataSource.currentUser.id;
    emit(
      state.copyWith(
        status: ProfileStatus.success,
        user: user,
        videos: videos,
        likedVideos: likedVideos,
        isCurrentUser: isCurrentUser,
      ),
    );
  }

  Future<void> _onLoadCurrentUserProfile(
    LoadCurrentUserProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(status: ProfileStatus.loading));
    await Future.delayed(const Duration(milliseconds: 400));
    final user = _dataSource.currentUser;
    final videos = _dataSource.getVideosByUserId(user.id);
    final likedVideos = _dataSource.getLikedVideosByUserId(user.id);
    emit(
      state.copyWith(
        status: ProfileStatus.success,
        user: user,
        videos: videos,
        likedVideos: likedVideos,
        isCurrentUser: true,
      ),
    );
  }

  void _onToggleFollow(ToggleFollowEvent event, Emitter<ProfileState> emit) {
    if (state.user == null) return;
    final updated = _dataSource.toggleFollow(event.userId);
    emit(state.copyWith(user: updated));
  }

  Future<void> _onUpdateProfile(
    UpdateProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    if (state.user == null) return;
    emit(state.copyWith(status: ProfileStatus.loading));
    await Future.delayed(const Duration(milliseconds: 500));
    final updated = state.user!.copyWith(
      displayName: event.displayName,
      bio: event.bio,
      website: event.website,
    );
    emit(state.copyWith(status: ProfileStatus.success, user: updated));
  }

  void _onSwitchProfileTab(
    SwitchProfileTabEvent event,
    Emitter<ProfileState> emit,
  ) {
    emit(state.copyWith(currentTabIndex: event.tabIndex));
  }
}
