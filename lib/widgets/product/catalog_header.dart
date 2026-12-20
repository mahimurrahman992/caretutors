import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/app_text.dart';

class CatalogHeader extends StatelessWidget {
  const CatalogHeader({super.key, required this.title, this.count});

  final String title;
  final int? count;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(4.w, 4.h, 4.w, 14.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Align(
                key: ValueKey(title),
                alignment: Alignment.centerLeft,
                child: AppText.heading(title, size: 28, maxLines: 1),
              ),
            ),
          ),
          if (count != null) AppText.caption('$count items'),
        ],
      ),
    );
  }
}
