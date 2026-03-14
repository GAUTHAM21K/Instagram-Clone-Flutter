// lib/features/home/presentation/widgets/post_card.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:instagram_clone/core/constants/app_icons.dart';
import 'package:instagram_clone/core/widgets/custom_snackbar.dart';
import 'package:instagram_clone/features/home/presentation/widgets/floating_heart.dart';
import '../../domain/entities/post_entity.dart';
import '../../domain/providers/feed_provider.dart';
import '../../../../core/constants/app_color.dart';

class PostCard extends ConsumerStatefulWidget {
  final PostEntity post;
  const PostCard({required this.post, super.key});

  @override
  ConsumerState<PostCard> createState() => _PostCardState();
}

class _PostCardState extends ConsumerState<PostCard>
    with TickerProviderStateMixin {
  int _currentCarouselIndex = 0;
  bool _showFloatingHeart = false;
  bool _isExpanded = false;
  bool _isZooming = false;
  Offset _tapPosition = Offset.zero;

  final TransformationController _transformationController =
      TransformationController();
  late AnimationController _animationController;
  Animation<Matrix4>? _animation;

  @override
  void initState() {
    super.initState();
    _animationController =
        AnimationController(
          vsync: this,
          duration: const Duration(milliseconds: 200),
        )..addListener(() {
          if (_animation != null) {
            _transformationController.value = _animation!.value;
          }
        });
    _transformationController.addListener(() {
      final double scale = _transformationController.value.getMaxScaleOnAxis();
      if (scale > 1.0 && !_isZooming) {
        setState(() => _isZooming = true);
      } else if (scale <= 1.0 && _isZooming) {
        setState(() => _isZooming = false);
      }
    });
  }

  void _onInteractionEnd(ScaleEndDetails details) {
    _animation =
        Matrix4Tween(
          begin: _transformationController.value,
          end: Matrix4.identity(),
        ).animate(
          CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
        );
    _animationController.forward(from: 0);
  }

  @override
  void dispose() {
    _transformationController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Header: User avatar, username, and location
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
          child: Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundImage: NetworkImage(
                  widget.post.author.profileImageUrl,
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        widget.post.author.username,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13.5,
                        ),
                      ),
                      if (widget.post.author.isVerified) ...[
                        const SizedBox(width: 4),
                        const Icon(
                          Icons.verified,
                          color: Colors.blue,
                          size: 13,
                        ),
                      ],
                    ],
                  ),
                  Text(
                    widget.post.author.location,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              const Icon(Icons.more_vert),
            ],
          ),
        ),

        // 2 & 3 & 4. Wrapped in a Stack to allow Zoom to cover bottom UI
        Stack(
          clipBehavior: Clip.none,
          children: [
            // The Action Bar and Caption go BELOW the media in the Stack
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Gap equal to image height to push content down
                SizedBox(height: screenWidth),

                // 3. Action Bar
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Column(
                      children: [
                        // Carousel Dots (Top)
                        if (widget.post.imageUrls.length > 1)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(
                                widget.post.imageUrls.length,
                                (index) => Container(
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 2,
                                  ),
                                  width: 6,
                                  height: 6,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: _currentCarouselIndex == index
                                        ? AppColors.blue
                                        : AppColors.lightGrey,
                                  ),
                                ),
                              ),
                            ),
                          ),

                        // Action Buttons (Bottom)
                        Row(
                          children: [
                            IconButton(
                              icon: Icon(
                                widget.post.isLiked
                                    ? AppIcons.heartFilled
                                    : AppIcons.heart,
                                color: widget.post.isLiked
                                    ? Colors.red
                                    : AppColors.black,
                              ),
                              onPressed: () => ref
                                  .read(feedProvider.notifier)
                                  .toggleLike(widget.post.id),
                            ),
                            IconButton(
                              // Comment icon usually has the tail on the right in modern IG icons
                              icon: const Icon(AppIcons.comment),
                              onPressed: () => InstagramSnackbar.show(
                                context,
                                "Comments coming soon",
                              ),
                            ),
                            IconButton(
                              icon: const Icon(AppIcons.share),
                              onPressed: () => InstagramSnackbar.show(
                                context,
                                "Share coming soon",
                              ),
                            ),
                            const Spacer(),
                            IconButton(
                              icon: Icon(
                                widget.post.isFavorite
                                    ? AppIcons.bookmarkFilled
                                    : AppIcons.bookmark,
                              ),
                              onPressed: () => ref
                                  .read(feedProvider.notifier)
                                  .toggleSave(widget.post.id),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),

                // 4. Caption Section
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Liked by craig_love and ${widget.post.likeCount} others',
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          const TextStyle textStyle = TextStyle(
                            color: Colors.black,
                            fontSize: 13.5,
                            height: 1.2,
                          );
                          final tp = TextPainter(
                            text: TextSpan(
                              text:
                                  '${widget.post.author.username} ${widget.post.caption}',
                              style: textStyle,
                            ),
                            maxLines: 2,
                            textDirection: TextDirection.ltr,
                          );
                          tp.layout(maxWidth: constraints.maxWidth - 60);
                          final bool isOverflowing = tp.didExceedMaxLines;

                          return GestureDetector(
                            onTap: () {
                              if (isOverflowing && !_isExpanded)
                                setState(() => _isExpanded = true);
                            },
                            child: RichText(
                              maxLines: _isExpanded ? null : 2,
                              overflow: _isExpanded
                                  ? TextOverflow.visible
                                  : TextOverflow.ellipsis,
                              text: TextSpan(
                                style: textStyle,
                                children: [
                                  TextSpan(
                                    text: '${widget.post.author.username} ',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  TextSpan(text: widget.post.caption),
                                  if (!_isExpanded && isOverflowing)
                                    TextSpan(
                                      text: '... more',
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ],
            ),

            // The Media Section sits ON TOP of the Column so it covers the text when zoomed
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: GestureDetector(
                onDoubleTapDown: (details) =>
                    _tapPosition = details.localPosition,
                onDoubleTap: () {
                  setState(() => _showFloatingHeart = true);
                  ref.read(feedProvider.notifier).toggleLike(widget.post.id);
                },
                child: SizedBox(
                  height: screenWidth,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      InteractiveViewer(
                        transformationController: _transformationController,
                        clipBehavior: Clip.none, // Scale over UI
                        panEnabled: false,
                        minScale: 1.0,
                        maxScale: 3.0,
                        onInteractionEnd: _onInteractionEnd,
                        child: PageView.builder(
                          physics: const ClampingScrollPhysics(),
                          itemCount: widget.post.imageUrls.length,
                          onPageChanged: (index) =>
                              setState(() => _currentCarouselIndex = index),
                          itemBuilder: (context, index) => CachedNetworkImage(
                            imageUrl: widget.post.imageUrls[index],
                            fit: BoxFit.cover,
                            placeholder: (context, url) =>
                                Container(color: AppColors.lightGrey),
                          ),
                        ),
                      ),
                      // Fraction Indicator
                      if (widget.post.imageUrls.length > 1 && !_isZooming)
                        Positioned(
                          top: 12,
                          right: 12,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.7),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Text(
                              '${_currentCarouselIndex + 1}/${widget.post.imageUrls.length}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),
                      // Positioned Animated Heart
                      if (_showFloatingHeart)
                        Positioned(
                          left: _tapPosition.dx - 55,
                          top: _tapPosition.dy - 55,
                          child: FloatingHeart(
                            isVisible: _showFloatingHeart,
                            onFinished: () =>
                                setState(() => _showFloatingHeart = false),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
