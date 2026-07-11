import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_styles.dart';
import '../models/home_models.dart';

class ReorderCard extends StatelessWidget {
  const ReorderCard({
    super.key,
    required this.item,
  });

  final ReorderRestaurantModel item;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    final theme = Theme.of(context);

    return Container(
      width: 200.w,
      decoration: AppStyles.sectionCardDecoration(),
      child: Padding(
        padding: EdgeInsets.all(10.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 36.r,
                  height: 36.r,
                  decoration: item.imagePath != null
                      ? BoxDecoration(
                          borderRadius: BorderRadius.circular(10.r),
                          image: DecorationImage(
                            image: AssetImage(item.imagePath!),
                            fit: BoxFit.cover,
                          ),
                        )
                      : BoxDecoration(
                          gradient: LinearGradient(
                            colors: item.colors,
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          shape: BoxShape.circle,
                        ),
                  child: item.imagePath != null
                      ? null
                      : Icon(
                          item.icon,
                          color: AppColors.surface,
                          size: 18.r,
                        ),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title.resolve(locale),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.labelLarge?.copyWith(
                          fontSize: 14.sp,
                          color: AppColors.darkText,
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Text(
                        item.description.resolve(locale),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.labelLarge?.copyWith(
                          fontSize: 13.sp,
                          color: AppColors.mutedText,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Icon(
                  Icons.refresh_rounded,
                  size: 20.r,
                  color: AppColors.primary,
                ),
                SizedBox(width: 4.w),
                Text(
                  context.tr('reorder_button'),
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontSize: 12.sp,
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
