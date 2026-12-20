import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../models/category.dart';
import '../common/shimmer_box.dart';
import 'category_chip.dart';

class CategoryChipBar extends StatelessWidget {
  const CategoryChipBar({
    super.key,
    required this.categories,
    required this.selectedSlug,
    required this.onSelected,
    this.isLoading = false,
  });

  final List<Category> categories;
  final String? selectedSlug;
  final ValueChanged<Category?> onSelected;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        itemCount: isLoading ? 5 : categories.length + 1,
        separatorBuilder: (context, index) => SizedBox(width: 8.w),
        itemBuilder: (context, index) {
          if (isLoading) return ShimmerBox(width: index == 0 ? 56.w : 96.w, radius: 30);

          final category = index == 0 ? null : categories[index - 1];
          return CategoryChip(
            label: category?.name ?? 'All',
            isSelected: category?.slug == selectedSlug,
            onTap: () => onSelected(category),
          );
        },
      ),
    );
  }
}
