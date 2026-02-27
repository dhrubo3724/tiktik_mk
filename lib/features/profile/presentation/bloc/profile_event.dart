import 'package:equatable/equatable.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();
  @override
  List<Object?> get props => [];
}

class LoadProfileEvent extends ProfileEvent {
  final String userId;
  const LoadProfileEvent(this.userId);
  @override
  List<Object?> get props => [userId];
}

class ToggleFollowEvent extends ProfileEvent {
  final String userId;
  const ToggleFollowEvent(this.userId);
  @override
  List<Object?> get props => [userId];
}

class LoadCurrentUserProfileEvent extends ProfileEvent {
  const LoadCurrentUserProfileEvent();
}

class UpdateProfileEvent extends ProfileEvent {
  final String? displayName;
  final String? bio;
  final String? website;
  const UpdateProfileEvent({this.displayName, this.bio, this.website});
  @override
  List<Object?> get props => [displayName, bio, website];
}

class SwitchProfileTabEvent extends ProfileEvent {
  final int tabIndex; // 0=Videos, 1=Liked
  const SwitchProfileTabEvent(this.tabIndex);
  @override
  List<Object?> get props => [tabIndex];
}
