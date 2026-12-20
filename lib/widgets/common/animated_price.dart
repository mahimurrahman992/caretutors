import 'package:flutter/material.dart';

import '../../core/theme/app_text.dart';

class AnimatedPrice extends StatelessWidget {
  const AnimatedPrice({super.key, required this.value, this.size = 22, this.color, this.countUp = false});

  final double value;
  final double size;
  final Color? color;
  final bool countUp;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: countUp ? 0 : value, end: value),
      duration: Duration(milliseconds: countUp ? 900 : 450),
      curve: Curves.easeOutCubic,
      builder: (context, animatedValue, child) => AppText.price(animatedValue, size: size, color: color),
    );
  }
}
