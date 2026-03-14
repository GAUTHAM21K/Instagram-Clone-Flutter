import 'package:flutter/foundation.dart';

@immutable
class UserEntity {
  final String id;
  final String username;
  final String profileImageUrl;
  final String location;
  final bool isVerified;

  const UserEntity({
    required this.id,
    required this.username,
    required this.profileImageUrl,
    required this.location,
    this.isVerified = false,
  });
}
