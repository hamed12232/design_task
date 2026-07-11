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
      children: [
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleMedium?.copyWith(
              color: AppColors.darkText,
              fontSize: 17.sp,
            ),
          ),
        ),
        if (actionText != null)
          Text(
            actionText!,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: AppColors.primary,
              fontSize: 12.sp,
            ),
          ),
      ],
    );
  }
}

