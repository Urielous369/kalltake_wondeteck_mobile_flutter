import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/utils/color_constant.dart';

class ZemVoiceWaveAnimation extends StatefulWidget {
  const ZemVoiceWaveAnimation({Key? key}) : super(key: key);

  @override
  State<ZemVoiceWaveAnimation> createState() => _ZemVoiceWaveAnimationState();
}

class _ZemVoiceWaveAnimationState extends State<ZemVoiceWaveAnimation> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    )..repeat();

    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(5, (index) {
            return Container(
              width: 3,
              height: 20 * (0.5 + (_animation.value * 0.5) * (index % 2 == 0 ? 1 : 0.7)),
              margin: const EdgeInsets.symmetric(horizontal: 2),
              decoration: BoxDecoration(
                color: ColorConstant.indigo300,
                borderRadius: BorderRadius.circular(2),
              ),
            );
          }),
        );
      },
    );
  }
} 