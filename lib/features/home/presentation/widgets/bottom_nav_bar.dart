import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';
import '../cubit/home_cubit.dart';

class HomeBottomNavBar extends StatelessWidget {
  const HomeBottomNavBar({
    super.key,
    required this.selectedIndex,
  });

  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 16.r,
            offset: Offset(0, -3.h),
          ),
        ],
      ),
      padding: EdgeInsets.only(bottom: 8.h, top: 8.h),
      child: SafeArea(
        top: false,
        child: Row(
          textDirection: Directionality.of(context),
          children: [
            _NavItem(
              label: 'home'.tr(),
              icon: Icons.home_rounded,
              isSelected: selectedIndex == 0,
              onTap: () => context.read<HomeCubit>().onBottomNavigationSelected(0),
            ),
            _NavItem(
              label: 'orders'.tr(),
              icon: Icons.receipt_long_rounded,
              isSelected: selectedIndex == 1,
              onTap: () => context.read<HomeCubit>().onBottomNavigationSelected(1),
            ),
            _NavItem(
              label: 'notifications'.tr(),
              icon: Icons.notifications_none_rounded,
              isSelected: selectedIndex == 2,
              onTap: () => context.read<HomeCubit>().onBottomNavigationSelected(2),
            ),
            _NavItem(
              label: 'account'.tr(),
              icon: Icons.person_outline_rounded,
              isSelected: selectedIndex == 3,
              onTap: () => context.read<HomeCubit>().onBottomNavigationSelected(3),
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
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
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
              Icon(icon, size: 22.r, color: color),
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

