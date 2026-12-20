import 'package:flutter/material.dart';

import '../../core/theme/app_text.dart';

class AnimatedPrice extends StatelessWidget {
  const AnimatedPrice({super.key, required this.value, this.size = 22, this.color});

  final double value;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(end: value),
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeOutCubic,
      builder: (context, animatedValue, child) => AppText.price(animatedValue, size: size, color: color),
    );
  }
}
