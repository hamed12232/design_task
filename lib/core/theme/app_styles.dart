import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/app_colors.dart';

class AppStyles {
  static BorderRadius cardRadius = BorderRadius.circular(16.r);
  static BorderRadius chipRadius = BorderRadius.circular(999.r);

  static List<BoxShadow> softShadow = [
    BoxShadow(
      color: AppColors.shadow,
      blurRadius: 16.r,
      offset: Offset(0, 6.h),
    ),
  ];

  static BoxDecoration sectionCardDecoration({List<Color>? colors}) {
    return BoxDecoration(
      borderRadius: cardRadius,
      gradient: colors == null
          ? null
          : LinearGradient(
              colors: colors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
      color: colors == null ? AppColors.surface : null,
      boxShadow: softShadow,
      border: Border.all(color: AppColors.border, width: 1.w),
    );
  }
}
