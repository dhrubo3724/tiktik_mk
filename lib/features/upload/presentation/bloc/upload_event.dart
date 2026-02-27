import 'package:equatable/equatable.dart';

abstract class UploadEvent extends Equatable {
  const UploadEvent();
  @override
  List<Object?> get props => [];
}

class SelectVideoEvent extends UploadEvent {
  final String videoPath;
  const SelectVideoEvent(this.videoPath);
  @override
  List<Object?> get props => [videoPath];
}

class SetCaptionEvent extends UploadEvent {
  final String caption;
  const SetCaptionEvent(this.caption);
  @override
  List<Object?> get props => [caption];
}

class SelectHashtagsEvent extends UploadEvent {
  final List<String> hashtags;
  const SelectHashtagsEvent(this.hashtags);
  @override
  List<Object?> get props => [hashtags];
}

class PostVideoEvent extends UploadEvent {
  const PostVideoEvent();
}

class ResetUploadEvent extends UploadEvent {
  const ResetUploadEvent();
}
