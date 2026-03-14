import 'package:flutter/foundation.dart';
import 'user_entity.dart';

@immutable
class PostEntity {
  final String id;
  final UserEntity author;
  final List<String> imageUrls;
  final String caption;
  final int likeCount;
  final bool isLiked;
  final bool isFavorite;
  final DateTime createdAt;

  const PostEntity({
    required this.id,
    required this.author,
    required this.imageUrls,
    required this.caption,
    required this.likeCount,
    required this.isLiked,
    required this.isFavorite,
    required this.createdAt,
  });

  // copyWith for Riverpod state updates (like toggling a heart)
  PostEntity copyWith({bool? isLiked, int? likeCount, bool? isFavorite}) {
    return PostEntity(
      id: id,
      author: author,
      imageUrls: imageUrls,
      caption: caption,
      likeCount: likeCount ?? this.likeCount,
      isLiked: isLiked ?? this.isLiked,
      isFavorite: isFavorite ?? this.isFavorite,
      createdAt: createdAt,
    );
  }
}
