import '../../domain/entities/post_entity.dart';
import 'user_model.dart';

class PostModel extends PostEntity {
  const PostModel({
    required super.id,
    required super.author,
    required super.imageUrls,
    required super.caption,
    required super.likeCount,
    required super.isLiked,
    required super.isFavorite,
    required super.createdAt,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id'],
      author: UserModel.fromJson(json['user']),
      imageUrls: List<String>.from(json['image_urls']),
      caption: json['caption'],
      likeCount: json['like_count'],
      isLiked: json['is_liked'] ?? false,
      isFavorite: json['is_favorite'] ?? false,
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}
