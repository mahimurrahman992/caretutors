import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';

class BrandTitle extends StatelessWidget {
  const BrandTitle({super.key, this.size = 30});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(text: 'nook', style: AppText.style(size: size, serif: true, color: AppColors.text(context))),
          TextSpan(text: '.', style: AppText.style(size: size, serif: true, color: AppColors.primary)),
        ],
      ),
    );
  }
}
