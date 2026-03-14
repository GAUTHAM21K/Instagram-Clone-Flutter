import 'dart:async';
import 'dart:math';
import '../../domain/entities/post_entity.dart';
import '../../domain/entities/user_entity.dart';

class PostRepository {
  final List<PostEntity> _mockDatabase = List.generate(50, (index) {
    final random = Random();
    final locations = [
      'Tokyo, Japan',
      'Palakkad, Kerala',
      'New York, USA',
      'London, UK',
      'Paris, France',
    ];
    final usernames = [
      'pixel_pioneer',
      'flutter_fanatic',
      'art_daily',
      'tech_guru',
      'nature_vibes',
    ];

    // Expanded descriptions for "See More" testing
    final captions = [
      'Clean architecture is the way. Exploring how Riverpod and Layered Architecture can make Flutter apps incredibly scalable and maintainable for long-term projects. #flutter #zrex #cleanarchitecture',
      'Exploring the hidden gems of Palakkad. From the lush green fields of Malampuzha to the historical significance of the Palakkad Fort, there is so much to see in this beautiful district of Kerala.',
      'Pinch-to-zoom is working flawlessly! I spent hours perfecting the TransformationController logic to ensure that the image returns smoothly to its original position without any jarring snaps. #uiux #mobiledev',
      'Another day, another pixel-perfect UI. Instagram has such a specific design language, from the 24px icon grid to the tight letter spacing in the Gabarito font for headings. Truly a masterclass in mobile design.',
      'Lazy loading this feed seamlessly. Implementing infinite scroll with a lazy-loading trigger when the user is within two posts of the bottom is essential for a fluid user experience. No more infinite spinners!',
    ];

    return PostEntity(
      id: 'post_$index',
      author: UserEntity(
        id: 'user_${index % 5}',
        username: usernames[index % 5],
        profileImageUrl: 'https://i.pravatar.cc/150?u=user_${index % 5}',
        location: locations[index % locations.length],
        isVerified: index % 3 == 0,
      ),
      imageUrls: [
        'https://picsum.photos/id/${index + 10}/1080/1080',
        if (index % 4 == 0) 'https://picsum.photos/id/${index + 100}/1080/1080',
      ],
      caption: captions[index % captions.length],
      likeCount: random.nextInt(10000),
      isLiked: false,
      isFavorite: index % 6 == 0,
      createdAt: DateTime.now().subtract(Duration(hours: index)),
    );
  });

  /// Fetches posts with a mandatory 1.5-second latency
  Future<List<PostEntity>> fetchPosts({int page = 1, int limit = 10}) async {
    // Force 1.5s delay to demonstrate Shimmer
    await Future.delayed(const Duration(milliseconds: 1500));

    // Simple Pagination logic
    final int startIndex = (page - 1) * limit;
    final int endIndex = startIndex + limit;

    if (startIndex >= _mockDatabase.length) {
      return [];
    }

    return _mockDatabase.sublist(
      startIndex,
      endIndex > _mockDatabase.length ? _mockDatabase.length : endIndex,
    );
  }
}
