import '../../domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.username,
    required super.profileImageUrl,
    required super.location,
    super.isVerified,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      username: json['username'],
      profileImageUrl: json['profile_image_url'],
      location: json['location'] ?? 'Unknown',
      isVerified: json['is_verified'] ?? false,
    );
  }
}
