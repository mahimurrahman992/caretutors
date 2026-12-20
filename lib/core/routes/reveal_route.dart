import 'dart:math' as math;

import 'package:flutter/material.dart';

class RevealRoute<T> extends PageRouteBuilder<T> {
  RevealRoute({required Widget page, required Offset center, double startRadius = 28})
      : super(
          transitionDuration: const Duration(milliseconds: 700),
          reverseTransitionDuration: const Duration(milliseconds: 500),
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final size = MediaQuery.sizeOf(context);
            final farthestX = math.max(center.dx, size.width - center.dx);
            final farthestY = math.max(center.dy, size.height - center.dy);
            final endRadius = math.sqrt(farthestX * farthestX + farthestY * farthestY);

            return AnimatedBuilder(
              animation: animation,
              child: child,
              builder: (context, child) {
                final progress = Curves.easeInOutCubic.transform(animation.value);
                final radius = startRadius + (endRadius - startRadius) * progress;
                return ClipPath(
                  clipper: _CircleRevealClipper(center: center, radius: radius),
                  child: child,
                );
              },
            );
          },
        );
}

class _CircleRevealClipper extends CustomClipper<Path> {
  _CircleRevealClipper({required this.center, required this.radius});

  final Offset center;
  final double radius;

  @override
  Path getClip(Size size) => Path()..addOval(Rect.fromCircle(center: center, radius: radius));

  @override
  bool shouldReclip(_CircleRevealClipper oldClipper) {
    return oldClipper.radius != radius || oldClipper.center != center;
  }
}
