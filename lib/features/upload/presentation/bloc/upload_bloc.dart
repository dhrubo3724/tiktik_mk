import 'package:flutter_bloc/flutter_bloc.dart';
import 'upload_event.dart';
import 'upload_state.dart';

class UploadBloc extends Bloc<UploadEvent, UploadState> {
  UploadBloc() : super(const UploadState()) {
    on<SelectVideoEvent>(_onSelectVideo);
    on<SetCaptionEvent>(_onSetCaption);
    on<SelectHashtagsEvent>(_onSelectHashtags);
    on<PostVideoEvent>(_onPostVideo);
    on<ResetUploadEvent>(_onReset);
  }

  void _onSelectVideo(SelectVideoEvent event, Emitter<UploadState> emit) {
    emit(state.copyWith(videoPath: event.videoPath, status: UploadStatus.idle));
  }

  void _onSetCaption(SetCaptionEvent event, Emitter<UploadState> emit) {
    emit(state.copyWith(caption: event.caption));
  }

  void _onSelectHashtags(SelectHashtagsEvent event, Emitter<UploadState> emit) {
    emit(state.copyWith(hashtags: event.hashtags));
  }

  Future<void> _onPostVideo(
      PostVideoEvent event, Emitter<UploadState> emit) async {
    emit(state.copyWith(status: UploadStatus.uploading, uploadProgress: 0));
    // Simulate upload progress
    for (int i = 1; i <= 5; i++) {
      await Future.delayed(const Duration(milliseconds: 400));
      emit(state.copyWith(uploadProgress: i / 5));
    }
    await Future.delayed(const Duration(milliseconds: 300));
    emit(state.copyWith(status: UploadStatus.success, uploadProgress: 1.0));
  }

  void _onReset(ResetUploadEvent event, Emitter<UploadState> emit) {
    emit(const UploadState());
  }
}
