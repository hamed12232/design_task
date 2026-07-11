import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';

class HomeBottomNavBar extends StatelessWidget {
  const HomeBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  final int selectedIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(
          top: BorderSide(color: AppColors.lightGrey.withValues(alpha: 0.6)),
        ),
      ),
      padding: EdgeInsets.only(bottom: 8.h, top: 8.h),
      child: SafeArea(
        top: false,
        child: Row(
          textDirection: Directionality.of(context),
          children: [
            _NavItem(
              label: context.tr('home'),
              icon: Icons.home_rounded,
              imagePath: AppAssets.navHome,
              isSelected: selectedIndex == 0,
              onTap: () => onTap(0),
            ),
            _NavItem(
              label: context.tr('orders'),
              icon: Icons.shopping_cart_outlined,
              imagePath: AppAssets.navOrders,
              isSelected: selectedIndex == 1,
              onTap: () => onTap(1),
            ),
            _NavItem(
              label: context.tr('notifications'),
              icon: Icons.notifications_none_rounded,
              imagePath: AppAssets.navNotifications,
              isSelected: selectedIndex == 2,
              onTap: () => onTap(2),
            ),
            _NavItem(
              label: context.tr('account'),
              icon: Icons.person_outline_rounded,
              imagePath: null,
              isSelected: selectedIndex == 3,
              onTap: () => onTap(3),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.label,
    this.icon,
    this.imagePath,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final IconData? icon;
  final String? imagePath;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? AppColors.primary : AppColors.mutedText;

    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 4.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (imagePath != null)
                Image.asset(
                  imagePath!,
                  width: 22.r,
                  height: 22.r,
                  color: color,
                )
              else if (icon != null)
                Icon(icon, size: 27.r, color: color)
              else
                SizedBox(height: 22.r),
              SizedBox(height: 4.h),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: color,
                      fontSize: 10.sp,
                      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
