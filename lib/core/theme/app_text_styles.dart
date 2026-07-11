import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_colors.dart';

class AppTextStyles {
  static TextTheme textTheme() {
    return GoogleFonts.tajawalTextTheme(
      TextTheme(
        // Categories Title / Sections (Figma: 23px, Regular, Height 100%, Letter Spacing 0.02em)
        titleLarge: TextStyle(
          fontSize: 23.sp,
          fontWeight: FontWeight.w400, // Regular (400)
          color: AppColors.darkText,
          height: 1.0,
          letterSpacing: 23.sp * 0.02,
        ),
        // Most Ordered Title / Card Title (Figma: 16px, Regular, Height 100%, Letter Spacing 0.01em)
        titleMedium: TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.w400, // Regular (400)
          color: AppColors.darkText,
          height: 1.0,
          letterSpacing: 16.sp * 0.01,
        ),
        // Reorder Restaurant Name / Description (Figma: 14px, Medium, Height 100%, Letter Spacing -0.03em)
        bodyLarge: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w500, // Medium (500)
          color: AppColors.darkText,
          height: 1.0,
          letterSpacing: 14.sp * -0.03,
        ),
        bodyMedium: TextStyle(
          fontSize: 13.sp,
          fontWeight: FontWeight.w500,
          color: AppColors.bodyText,
          height: 1.35,
        ),
        bodySmall: TextStyle(
          fontSize: 11.sp,
          fontWeight: FontWeight.w500,
          color: AppColors.mutedText,
          height: 1.3,
        ),
        labelLarge: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w600,
          color: AppColors.darkText,
          height: 1.2,
        ),
        labelMedium: TextStyle(
          fontSize: 12.sp,
          fontWeight: FontWeight.w600,
          color: AppColors.darkText,
          height: 1.2,
        ),
      ),
    );
  }
}
