import 'package:equatable/equatable.dart';
import '../../domain/entities/comment_entity.dart';

enum CommentsStatus { initial, loading, success, posting, failure }

class CommentsState extends Equatable {
  final CommentsStatus status;
  final List<CommentEntity> comments;
  final String? errorMessage;
  final String? currentVideoId;
  final bool isPosting;

  const CommentsState({
    this.status = CommentsStatus.initial,
    this.comments = const [],
    this.errorMessage,
    this.currentVideoId,
    this.isPosting = false,
  });

  CommentsState copyWith({
    CommentsStatus? status,
    List<CommentEntity>? comments,
    String? errorMessage,
    String? currentVideoId,
    bool? isPosting,
  }) {
    return CommentsState(
      status: status ?? this.status,
      comments: comments ?? this.comments,
      errorMessage: errorMessage ?? this.errorMessage,
      currentVideoId: currentVideoId ?? this.currentVideoId,
      isPosting: isPosting ?? this.isPosting,
    );
  }

  @override
  List<Object?> get props => [
    status,
    comments,
    errorMessage,
    currentVideoId,
    isPosting,
  ];
}
