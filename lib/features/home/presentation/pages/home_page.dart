import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';
import '../models/home_models.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/categories_list.dart';
import '../widgets/home_app_bar.dart';
import '../widgets/may_love_list.dart';
import '../widgets/most_order_list.dart';
import '../widgets/promo_slider.dart';
import '../widgets/reorder_list.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/section_header.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedBottomIndex = 0;
  final _content = HomeMockData.content;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 10.h),
                      HomeAppBar(
                        title: 'current_city'.tr(),
                        actionText: 'change_city'.tr(),
                      ),
                      SizedBox(height: 14.h),
                      const SearchBarWidget(),
                      SizedBox(height: 16.h),
                      PromoSlider(
                        banners: _content.promoBanners,
                      ),
                      SizedBox(height: 18.h),
                      SectionHeader(title: 'categories_title'.tr()),
                      SizedBox(height: 12.h),
                      CategoriesList(categories: _content.categories),
                      SizedBox(height: 18.h),
                      SectionHeader(title: 'reorder_title'.tr()),
                      SizedBox(height: 12.h),
                      ReorderList(items: _content.reorderRestaurants),
                      SizedBox(height: 18.h),
                      SectionHeader(title: 'most_ordered_title'.tr(), actionText: 'all'.tr()),
                      SizedBox(height: 12.h),
                      MostOrderList(items: _content.mostOrderedProducts),
                      SizedBox(height: 18.h),
                      SectionHeader(title: 'may_love_title'.tr()),
                      SizedBox(height: 12.h),
                      MayLoveList(items: _content.mayLoveOffers),
                      SizedBox(height: 24.h),
                    ],
                  ),
                ),
              ),
            ),
            HomeBottomNavBar(
              selectedIndex: _selectedBottomIndex,
              onTap: (index) {
                setState(() {
                  _selectedBottomIndex = index;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}




