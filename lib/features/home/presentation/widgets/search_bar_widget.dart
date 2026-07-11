import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';

class SearchBarWidget extends StatelessWidget {
  const SearchBarWidget({super.key});

  @override
  Widget build(BuildContext context) {

    return Row(
      children: [
        // Cart and Price Widget (Left side in RTL)
        Container(
          height: 42.h,
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(color: AppColors.border, width: 1.w),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'cart_price'.tr(),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.darkText,
                      fontWeight: FontWeight.bold,
                      fontSize: 12.sp,
                    ),
              ),
              SizedBox(width: 8.w),
              Container(
                width: 1.w,
                height: 20.h,
                color: AppColors.border,
              ),
              SizedBox(width: 8.w),
              Stack(
                clipBehavior: Clip.none,
                children: [
                  SvgPicture.asset(
                    AppAssets.cartIcon,
                    width: 20.r,
                    height: 20.r,
                    colorFilter: const ColorFilter.mode(
                      AppColors.darkText,
                      BlendMode.srcIn,
                    ),
                  ),
                  PositionedDirectional(
                    top: -6.h,
                    end: -6.w,
                    child: Container(
                      width: 16.r,
                      height: 16.r,
                      decoration: BoxDecoration(
                        color: AppColors.accent,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.surface, width: 1.w),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '50',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: AppColors.surface,
                              fontSize: 8.sp,
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(width: 10.w),
        // Search Input field
        Expanded(
          child: Container(
            height: 42.h,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(14.r),
              border: Border.all(color: AppColors.border, width: 1.w),
            ),
            child: TextField(
              readOnly: true,
              showCursor: false,
              textDirection: Directionality.of(context),
              decoration: InputDecoration(
                hintText: 'search_hint'.tr(),
                prefixIcon: Padding(
                  padding: EdgeInsets.all(11.r),
                  child: SvgPicture.asset(
                    AppAssets.searchIcon,
                    width: 20.r,
                    height: 20.r,
                    colorFilter: const ColorFilter.mode(
                      AppColors.mutedText,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
                hintStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.mutedText,
                      fontSize: 12.sp,
                    ),
                border: InputBorder.none,
                disabledBorder: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 12.w,
                  vertical: 12.h,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
