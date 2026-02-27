import 'package:equatable/equatable.dart';
import '../../../auth/domain/entities/user_entity.dart';

class CommentEntity extends Equatable {
  final String id;
  final String videoId;
  final UserEntity author;
  final String text;
  final int likesCount;
  final bool isLiked;
  final List<CommentEntity> replies;
  final DateTime createdAt;

  const CommentEntity({
    required this.id,
    required this.videoId,
    required this.author,
    required this.text,
    this.likesCount = 0,
    this.isLiked = false,
    this.replies = const [],
    required this.createdAt,
  });

  CommentEntity copyWith({
    String? id,
    String? videoId,
    UserEntity? author,
    String? text,
    int? likesCount,
    bool? isLiked,
    List<CommentEntity>? replies,
    DateTime? createdAt,
  }) {
    return CommentEntity(
      id: id ?? this.id,
      videoId: videoId ?? this.videoId,
      author: author ?? this.author,
      text: text ?? this.text,
      likesCount: likesCount ?? this.likesCount,
      isLiked: isLiked ?? this.isLiked,
      replies: replies ?? this.replies,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    videoId,
    author,
    text,
    likesCount,
    isLiked,
    replies,
    createdAt,
  ];
}
