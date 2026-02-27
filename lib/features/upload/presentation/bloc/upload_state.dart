import 'package:equatable/equatable.dart';

enum UploadStatus { idle, picking, uploading, success, failure }

class UploadState extends Equatable {
  final UploadStatus status;
  final String? videoPath;
  final String caption;
  final List<String> hashtags;
  final double uploadProgress;
  final String? errorMessage;

  const UploadState({
    this.status = UploadStatus.idle,
    this.videoPath,
    this.caption = '',
    this.hashtags = const [],
    this.uploadProgress = 0.0,
    this.errorMessage,
  });

  UploadState copyWith({
    UploadStatus? status,
    String? videoPath,
    String? caption,
    List<String>? hashtags,
    double? uploadProgress,
    String? errorMessage,
  }) {
    return UploadState(
      status: status ?? this.status,
      videoPath: videoPath ?? this.videoPath,
      caption: caption ?? this.caption,
      hashtags: hashtags ?? this.hashtags,
      uploadProgress: uploadProgress ?? this.uploadProgress,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props =>
      [status, videoPath, caption, hashtags, uploadProgress, errorMessage];
}
