import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/categories_list.dart';
import '../widgets/home_app_bar.dart';
import '../widgets/may_love_list.dart';
import '../widgets/most_order_list.dart';
import '../widgets/promo_slider.dart';
import '../widgets/reorder_list.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/section_header.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is HomeLoading || state is HomeInitial) {
              return Center(
                child: Text(
                  'loading'.tr(),
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              );
            }

            if (state is HomeFailure) {
              return Center(
                child: Text(
                  'load_failed'.tr(),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              );
            }

            final successState = state as HomeSuccess;

            return Column(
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
                            banners: successState.content.promoBanners,
                            currentPageIndex: successState.currentPromoPageIndex,
                          ),
                          SizedBox(height: 18.h),
                          SectionHeader(title: 'categories_title'.tr()),
                          SizedBox(height: 12.h),
                          CategoriesList(categories: successState.content.categories),
                          SizedBox(height: 18.h),
                          SectionHeader(title: 'reorder_title'.tr()),
                          SizedBox(height: 12.h),
                          ReorderList(items: successState.content.reorderRestaurants),
                          SizedBox(height: 18.h),
                          SectionHeader(title: 'most_ordered_title'.tr(), actionText: 'all'.tr()),
                          SizedBox(height: 12.h),
                          MostOrderList(items: successState.content.mostOrderedProducts),
                          SizedBox(height: 18.h),
                          SectionHeader(title: 'may_love_title'.tr()),
                          SizedBox(height: 12.h),
                          MayLoveList(items: successState.content.mayLoveOffers),
                          SizedBox(height: 24.h),
                        ],
                      ),
                    ),
                  ),
                ),
                HomeBottomNavBar(selectedIndex: successState.selectedBottomIndex),
              ],
            );
          },
        ),
      ),
    );
  }
}

