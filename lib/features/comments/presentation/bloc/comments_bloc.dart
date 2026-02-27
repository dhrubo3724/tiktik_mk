import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/mock_data_source.dart';

import 'comments_event.dart';
import 'comments_state.dart';

class CommentsBloc extends Bloc<CommentsEvent, CommentsState> {
  final MockDataSource _dataSource;

  CommentsBloc({MockDataSource? dataSource})
      : _dataSource = dataSource ?? MockDataSource(),
        super(const CommentsState()) {
    on<LoadCommentsEvent>(_onLoadComments);
    on<PostCommentEvent>(_onPostComment);
    on<LikeCommentEvent>(_onLikeComment);
    on<DeleteCommentEvent>(_onDeleteComment);
  }

  Future<void> _onLoadComments(
    LoadCommentsEvent event,
    Emitter<CommentsState> emit,
  ) async {
    emit(
      state.copyWith(
        status: CommentsStatus.loading,
        currentVideoId: event.videoId,
      ),
    );
    await Future.delayed(const Duration(milliseconds: 500));
    final comments = _dataSource.getCommentsByVideoId(event.videoId);
    emit(state.copyWith(status: CommentsStatus.success, comments: comments));
  }

  Future<void> _onPostComment(
    PostCommentEvent event,
    Emitter<CommentsState> emit,
  ) async {
    if (event.text.trim().isEmpty) return;
    emit(state.copyWith(isPosting: true));
    await Future.delayed(const Duration(milliseconds: 300));
    final newComment = _dataSource.addComment(event.videoId, event.text.trim());
    emit(
      state.copyWith(
        isPosting: false,
        comments: [newComment, ...state.comments],
      ),
    );
  }

  void _onLikeComment(LikeCommentEvent event, Emitter<CommentsState> emit) {
    final updated = state.comments.map((c) {
      if (c.id == event.commentId) {
        return c.copyWith(
          isLiked: !c.isLiked,
          likesCount: c.isLiked ? c.likesCount - 1 : c.likesCount + 1,
        );
      }
      return c;
    }).toList();
    emit(state.copyWith(comments: updated));
  }

  void _onDeleteComment(DeleteCommentEvent event, Emitter<CommentsState> emit) {
    final updated =
        state.comments.where((c) => c.id != event.commentId).toList();
    emit(state.copyWith(comments: updated));
  }
}
