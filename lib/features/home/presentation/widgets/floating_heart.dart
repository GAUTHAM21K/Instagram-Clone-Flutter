import 'package:flutter/material.dart';
import 'package:instagram_clone/core/constants/app_color.dart';

class FloatingHeart extends StatefulWidget {
  final bool isVisible;
  final VoidCallback onFinished;

  const FloatingHeart({
    required this.isVisible,
    required this.onFinished,
    super.key,
  });

  @override
  State<FloatingHeart> createState() => _FloatingHeartState();
}

class _FloatingHeartState extends State<FloatingHeart>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;
  late Animation<double> _rotation;

  @override
  void initState() {
    super.initState();
    // 600ms provides enough time for the pop, tilt, and shrink
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    // Updated Scale Sequence: Pop up (elastic), then shrink back to 0.0
    _scale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(
          begin: 0.0,
          end: 1.3,
        ).chain(CurveTween(curve: Curves.elasticOut)),
        weight: 60,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: 1.3,
          end: 0.0,
        ).chain(CurveTween(curve: Curves.easeInBack)),
        weight: 40,
      ),
    ]).animate(_controller);

    // Subtle tilt animation
    _rotation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(
          begin: -0.05,
          end: 0.05,
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: 0.05,
          end: 0.0,
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 50,
      ),
    ]).animate(_controller);

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) widget.onFinished();
    });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _rotation,
      child: ScaleTransition(
        scale: _scale,
        child: ShaderMask(
          shaderCallback: (Rect bounds) {
            return const LinearGradient(
              begin: Alignment.bottomLeft,
              end: Alignment.topRight,
              colors: [
                AppColors.yellow,
                AppColors.orange,
                AppColors.darkPink,
                AppColors.royalBlue,
              ],
            ).createShader(bounds);
          },
          child: const Icon(
            Icons.favorite,
            color: Colors.white,
            size: 110,
            shadows: [
              Shadow(
                color: Colors.black26,
                blurRadius: 15,
                offset: Offset(0, 5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
