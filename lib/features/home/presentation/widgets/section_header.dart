import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.actionText,
  });

  final String title;
  final String? actionText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      textDirection: TextDirection.rtl,
      children: [
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleMedium?.copyWith(
              color: AppColors.darkText,
              fontSize: 17.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        if (actionText != null)
          Row(
            mainAxisSize: MainAxisSize.min,
            textDirection: TextDirection.ltr,
            children: [
              Icon(
                Icons.keyboard_arrow_left_rounded,
                size: 18.r,
                color: AppColors.primary,
              ),
              SizedBox(width: 2.w),
              Text(
                actionText!,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: AppColors.primary,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
      ],
    );
  }
}
