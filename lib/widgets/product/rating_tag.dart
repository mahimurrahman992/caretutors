import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text.dart';

class RatingTag extends StatelessWidget {
  const RatingTag({super.key, required this.rating, this.size = 12});

  final double rating;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.star_rounded, size: (size + 3).sp, color: AppColors.rating),
        SizedBox(width: 2.w),
        AppText.caption(rating.toStringAsFixed(1), size: size, weight: FontWeight.w700, color: AppColors.text(context)),
      ],
    );
  }
}
