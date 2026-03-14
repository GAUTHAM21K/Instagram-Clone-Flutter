import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../data/repositories/post_repository.dart';
import '../entities/post_entity.dart';

/// Enum to manage the Feed Filter state (Following vs Favorites)
enum FeedFilter { following, favorites }

/// Provider for the current filter selection
final feedFilterProvider = StateProvider<FeedFilter>(
  (ref) => FeedFilter.following,
);

/// Main Provider for the Home Feed using AsyncNotifier

final feedProvider = AsyncNotifierProvider<FeedNotifier, List<PostEntity>>(() {
  return FeedNotifier();
});

class FeedNotifier extends AsyncNotifier<List<PostEntity>> {
  final PostRepository _repository = PostRepository();
  int _currentPage = 1;
  bool _isFetchingMore = false;

  @override
  Future<List<PostEntity>> build() async {
    return await _repository.fetchPosts(page: _currentPage);
  }

  /// Implements "Lazy Loading"
  Future<void> fetchNextPage() async {
    if (_isFetchingMore) return;

    _isFetchingMore = true;
    _currentPage++;

    try {
      final newPosts = await _repository.fetchPosts(page: _currentPage);
      final currentPosts = state.value ?? [];

      // Append new posts seamlessly
      state = AsyncValue.data([...currentPosts, ...newPosts]);
      // ignore: unused_catch_stack
    } catch (e, st) {
      // In a real app, you might want to handle this more gracefully
      _currentPage--;
    } finally {
      _isFetchingMore = false;
    }
  }

  /// Toggles the 'Like' state
  void toggleLike(String postId) {
    final currentPosts = state.value ?? [];
    state = AsyncValue.data([
      for (final post in currentPosts)
        if (post.id == postId)
          post.copyWith(
            isLiked: !post.isLiked,
            likeCount: post.isLiked ? post.likeCount - 1 : post.likeCount + 1,
          )
        else
          post,
    ]);
  }

  /// Toggles the 'Save'
  void toggleSave(String postId) {
    final currentPosts = state.value ?? [];
    state = AsyncValue.data([
      for (final post in currentPosts)
        if (post.id == postId)
          post.copyWith(isFavorite: !post.isFavorite)
        else
          post,
    ]);
  }
}

/// Provider that returns the filtered list based on Following/Favorites selection
final filteredFeedProvider = Provider<List<PostEntity>>((ref) {
  final posts = ref.watch(feedProvider).value ?? [];
  final filter = ref.watch(feedFilterProvider);

  if (filter == FeedFilter.favorites) {
    return posts.where((post) => post.isFavorite).toList();
  }

  return posts;
});
