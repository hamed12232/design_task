import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_styles.dart';
import '../models/home_models.dart';

class MostOrderCard extends StatelessWidget {
  const MostOrderCard({
    super.key,
    required this.item,
  });

  final MostOrderedProductModel item;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    final theme = Theme.of(context);

    return Container(
      width: 164.w,
      decoration: AppStyles.sectionCardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
            child: Image.asset(
              item.imagePath,
              fit: BoxFit.cover,
              width: 164.w,
              height: 102.h,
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
                      fontSize: 11.sp,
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
                                fontSize: 8.sp,
                                color: AppColors.bodyText,
                              ),
                            ),
                          ),
                        )
                        .toList(growable: false),
                  ),
                  const Spacer(),
                  Row(
                    textDirection: TextDirection.ltr,
                    children: [
                      Expanded(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SvgPicture.asset(
                              AppAssets.deliveryIcon,
                              width: 13.r,
                              height: 13.r,
                              colorFilter: const ColorFilter.mode(
                                AppColors.mutedText,
                                BlendMode.srcIn,
                              ),
                            ),
                            SizedBox(width: 3.w),
                            Text(
                              item.prepTime.resolve(locale),
                              style: theme.textTheme.bodySmall?.copyWith(
                                fontSize: 9.sp,
                              ),
                            ),
                            SizedBox(width: 6.w),
                            Text(
                              '•',
                              style: theme.textTheme.bodySmall?.copyWith(
                                fontSize: 9.sp,
                                color: AppColors.mutedText,
                              ),
                            ),
                            SizedBox(width: 6.w),
                            Icon(
                              Icons.star_rounded,
                              size: 13.r,
                              color: AppColors.accent,
                            ),
                            SizedBox(width: 2.w),
                            Text(
                              item.rating.toStringAsFixed(1),
                              style: theme.textTheme.bodySmall?.copyWith(
                                fontSize: 9.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 6.w),
                      Text(
                        item.price.resolve(locale),
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontSize: 13.sp,
                          color: AppColors.accent,
                          fontWeight: FontWeight.w800,
                        ),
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
