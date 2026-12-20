import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_colors.dart';
import 'pressable_scale.dart';

class RoundIconButton extends StatelessWidget {
  const RoundIconButton({super.key, required this.icon, required this.onTap, this.size = 44, this.iconColor});

  final IconData icon;
  final VoidCallback onTap;
  final double size;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onTap,
      scale: 0.88,
      child: Container(
        width: size.r,
        height: size.r,
        decoration: BoxDecoration(
          color: AppColors.surface(context),
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.border(context)),
        ),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 400),
          transitionBuilder: (child, animation) => RotationTransition(
            turns: Tween<double>(begin: 0.5, end: 1).animate(animation),
            child: ScaleTransition(scale: animation, child: child),
          ),
          child: Icon(icon, key: ValueKey(icon), size: (size * 0.46).sp, color: iconColor ?? AppColors.text(context)),
        ),
      ),
    );
  }
}
