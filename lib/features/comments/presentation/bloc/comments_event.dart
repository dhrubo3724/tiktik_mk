import 'package:equatable/equatable.dart';

abstract class CommentsEvent extends Equatable {
  const CommentsEvent();
  @override
  List<Object?> get props => [];
}

class LoadCommentsEvent extends CommentsEvent {
  final String videoId;
  const LoadCommentsEvent(this.videoId);
  @override
  List<Object?> get props => [videoId];
}

class PostCommentEvent extends CommentsEvent {
  final String videoId;
  final String text;
  const PostCommentEvent({required this.videoId, required this.text});
  @override
  List<Object?> get props => [videoId, text];
}

class LikeCommentEvent extends CommentsEvent {
  final String commentId;
  const LikeCommentEvent(this.commentId);
  @override
  List<Object?> get props => [commentId];
}

class DeleteCommentEvent extends CommentsEvent {
  final String commentId;
  const DeleteCommentEvent(this.commentId);
  @override
  List<Object?> get props => [commentId];
}
