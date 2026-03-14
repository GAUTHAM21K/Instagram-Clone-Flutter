import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:instagram_clone/core/constants/app_icons.dart';
import 'package:instagram_clone/core/widgets/shimmer_loader.dart';
import 'package:instagram_clone/features/home/domain/providers/feed_provider.dart';
import 'package:instagram_clone/features/home/presentation/widgets/story_tray.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../widgets/post_card.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 500) {
        ref.read(feedProvider.notifier).fetchNextPage();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final feedAsync = ref.watch(feedProvider);
    final filteredPosts = ref.watch(filteredFeedProvider);

    return Scaffold(
      body: feedAsync.when(
        data: (_) => SafeArea(
          child: CustomScrollView(
            controller: _scrollController,
            slivers: [
              // 1. SliverAppBar with Instagram branding
              SliverAppBar(
                floating: true, // Disappears on scroll down
                snap: true, // Reappears immediately on scroll up
                centerTitle: true,
                backgroundColor: Colors.white,
                elevation: 0.5,
                leading: IconButton(
                  icon: const Icon(AppIcons.add, size: 26),
                  onPressed: () {},
                ),
                title: SvgPicture.asset(
                  'assets/images/instagram_logo.svg',
                  height: 32,
                  fit: BoxFit.contain,
                  alignment: Alignment.center,
                  colorFilter: const ColorFilter.mode(
                    Colors.black,
                    BlendMode.srcIn,
                  ),
                ),
                actions: [
                  IconButton(
                    icon: const Icon(AppIcons.notifications),
                    onPressed: () {},
                  ),
                ],
              ),

              // 2. StoryTray as a Sliver
              const SliverToBoxAdapter(child: StoryTray()),

              // 3. Feed Posts as a SliverList
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => PostCard(post: filteredPosts[index]),
                  childCount: filteredPosts.length,
                ),
              ),
            ],
          ),
        ),
        loading: () => const ShimmerLoader(),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
    );
  }
}
