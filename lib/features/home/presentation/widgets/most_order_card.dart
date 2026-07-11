import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_styles.dart';
import '../models/home_models.dart';

class MostOrderCard extends StatelessWidget {
  const MostOrderCard({super.key, required this.item});

  final MostOrderedProductModel item;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    final theme = Theme.of(context);

    return Container(
      width: 240.w,

      decoration: AppStyles.sectionCardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(8.r)),
            child: Image.asset(
              item.imagePath,
              fit: BoxFit.cover,
              width: 240.w,
              height: 120.h,
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(10.w, 8.h, 10.w, 8.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title.resolve(locale),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelLarge?.copyWith(
                      fontSize: 16.sp,
                      color: AppColors.darkText,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Wrap(
                    spacing: 4.w,
                    runSpacing: 4.h,
                    children: item.addons
                        .map(
                          (addon) => Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 6.w,
                              vertical: 3.h,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.background,
                              borderRadius: BorderRadius.circular(999.r),
                            ),
                            child: Text(
                              addon.resolve(locale),
                              style: theme.textTheme.bodySmall?.copyWith(
                                fontSize: 12.sp,
                                color: AppColors.grey,
                              ),
                            ),
                          ),
                        )
                        .toList(growable: false),
                  ),

                  Row(
                    textDirection: TextDirection.ltr,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      // 1. Rating number
                      Text(
                        item.rating.toStringAsFixed(1),
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontSize: 12.sp,
                          color: AppColors.mutedText,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(width: 4.w),
                      // 2. Star border icon
                      Icon(
                        Icons.star_border_rounded,
                        size: 16.r,
                        color: AppColors.mutedText,
                      ),
                      SizedBox(width: 6.w),
                      // 3. Dot separator
                      Text(
                        '•',
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontSize: 30.sp,
                          color: AppColors.grey,
                        ),
                      ),
                      SizedBox(width: 6.w),
                      // 4. Price text (e.g. 15 ج)
                      Text(
                        item.price.resolve(locale),
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontSize: 12.sp,
                          color: AppColors.mutedText,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(width: 4.w),
                      // 5. Delivery motor bike icon
                      Image.asset(
                        AppAssets.deliveryBikeNew,
                        width: 16.r,
                        height: 16.r,
                        color: AppColors.mutedText,
                      ),
                      SizedBox(width: 6.w),
                      // 6. Dot separator
                      Text(
                        '•',
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontSize: 30.sp,
                          color: AppColors.grey,
                        ),
                      ),
                      SizedBox(width: 6.w),
                      // 7. Prep Time text (e.g. 45 دقيقة)
                      Text(
                        item.prepTime.resolve(locale),
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontSize: 12.sp,
                          color: AppColors.mutedText,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(width: 4.w),
                      // 8. 24h Timer icon
                      Image.asset(
                        AppAssets.arrivalTimeNew,
                        width: 16.r,
                        height: 16.r,
                        color: AppColors.mutedText,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
