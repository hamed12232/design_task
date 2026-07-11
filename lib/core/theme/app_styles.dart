import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/app_colors.dart';

class AppStyles {
  static BorderRadius cardRadius = BorderRadius.circular(8.r);
  static BorderRadius chipRadius = BorderRadius.circular(8.r);


  static BoxDecoration sectionCardDecoration() {
    return BoxDecoration(
      borderRadius: cardRadius,
      color:  AppColors.surface,
  
      border: Border.all(color: AppColors.border, width: 1.w),
    );
  }
}
