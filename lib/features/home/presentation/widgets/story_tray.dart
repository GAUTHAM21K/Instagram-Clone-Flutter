import 'package:flutter/material.dart';
import 'package:instagram_clone/core/constants/app_color.dart';

class StoryTray extends StatelessWidget {
  const StoryTray({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 115, // Increased height for larger modern circles
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.lightGrey, width: 0.5),
        ),
      ),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        itemCount: 10,
        itemBuilder: (context, index) {
          final bool isMyStory = index == 0;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: SizedBox(
              width: 74, // Widened to accommodate larger icons
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Stack(
                    children: [
                      // Story Circle
                      Container(
                        padding: const EdgeInsets.all(2.5),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          // Only show gradient border if it's not "My Story" (modern IG style)
                          // or if "My Story" has an active story.
                          gradient: isMyStory
                              ? null
                              : const LinearGradient(
                                  colors: [
                                    AppColors.yellow,
                                    AppColors.darkPink,
                                    AppColors.royalBlue,
                                  ],
                                  begin: Alignment.bottomLeft,
                                  end: Alignment.topRight,
                                ),
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: const BoxDecoration(
                            color: AppColors.white,
                            shape: BoxShape.circle,
                          ),
                          child: CircleAvatar(
                            radius: 32, // Increased from 28 for modern look
                            backgroundImage: NetworkImage(
                              'https://i.pravatar.cc/150?u=story_$index',
                            ),
                          ),
                        ),
                      ),
                      // Add (+) Badge for "Your Story"
                      if (isMyStory)
                        Positioned(
                          right: 2,
                          bottom: 2,
                          child: Container(
                            height: 22,
                            width: 22,
                            decoration: BoxDecoration(
                              color: Colors.blue,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            child: const Icon(
                              Icons.add,
                              color: Colors.white,
                              size: 16,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    isMyStory ? "Your Story" : "user_$index",
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w400,
                      letterSpacing: -0.2,
                    ),
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
