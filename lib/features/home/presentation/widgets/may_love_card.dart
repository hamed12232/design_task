import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_styles.dart';
import '../models/home_models.dart';

class MayLoveCard extends StatelessWidget {
  const MayLoveCard({super.key, required this.item});

  final MayLoveOfferModel item;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    final theme = Theme.of(context);

    // Hardcoded old price for visual accuracy as shown in the design image (e.g. 60 ج.م)
    final String oldPriceStr = locale.languageCode == 'ar'
        ? '60 ج.م'
        : 'EGP 60';

    return Container(
      width: 165.w,
      decoration: AppStyles.sectionCardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(10.r)),
            child: Image.asset(
              item.imagePath,
              fit: BoxFit.cover,
              width: 165.w,
              height: 130.h,
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(10.w, 8.h, 10.w, 8.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    item.foodName.resolve(locale),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelLarge?.copyWith(
                      fontSize: 16.sp,
                      color: AppColors.darkText,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        item.price.resolve(locale),
                        style: theme.textTheme.labelLarge?.copyWith(
                          fontSize: 14.sp,
                          color: AppColors.accent,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        oldPriceStr,
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontSize: 11.sp,
                          color: AppColors.mutedText,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    textDirection: TextDirection.ltr,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          item.restaurantName.resolve(locale),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontSize: 12.sp,
                            color: AppColors.black,
                          ),
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Container(
                        width: 32.r,
                        height: 32.r,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.r),
                          image: item.logoPath != null
                              ? DecorationImage(
                                  image: AssetImage(item.logoPath!),
                                  fit: BoxFit.cover,
                                )
                              : null,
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
