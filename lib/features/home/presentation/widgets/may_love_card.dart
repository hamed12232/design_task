import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_assets.dart';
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
      width: 160.w,
      decoration: AppStyles.sectionCardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
                child: Image.asset(
                  item.imagePath,
                  fit: BoxFit.cover,
                  width: 160.w,
                  height: 104.h,
                ),
              ),
              // Cart button overlay on bottom-start of the image
              PositionedDirectional(
                bottom: 8.h,
                start: 8.w,
                child: Container(
                  width: 28.r,
                  height: 28.r,
                  decoration: const BoxDecoration(
                    color: AppColors.surface,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(6.r),
                    child: SvgPicture.asset(
                      AppAssets.cartIcon,
                      colorFilter: const ColorFilter.mode(
                        AppColors.darkText,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ),
            ],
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
                      fontSize: 11.sp,
                      color: AppColors.darkText,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        item.price.resolve(locale),
                        style: theme.textTheme.labelLarge?.copyWith(
                          fontSize: 12.sp,
                          color: AppColors.accent,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        oldPriceStr,
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontSize: 9.sp,
                          color: AppColors.mutedText,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          item.restaurantName.resolve(locale),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontSize: 9.sp,
                            color: AppColors.mutedText,
                          ),
                        ),
                      ),
                      // Round black/gold logo placeholder to represent the restaurant icon in the design
                      Container(
                        width: 18.r,
                        height: 18.r,
                        decoration: BoxDecoration(
                          color: const Color(0xFF1D232B),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFFFFAF3A),
                            width: 0.8.w,
                          ),
                          image: item.logoPath != null
                              ? DecorationImage(
                                  image: AssetImage(item.logoPath!),
                                  fit: BoxFit.cover,
                                )
                              : null,
                        ),
                        child: item.logoPath != null
                            ? null
                            : Center(
                                child: Icon(
                                  Icons.restaurant_menu_rounded,
                                  size: 10.r,
                                  color: const Color(0xFFFFAF3A),
                                ),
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
