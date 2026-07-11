import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_colors.dart';
import '../models/home_models.dart';
import '../cubit/home_cubit.dart';

class PromoSlider extends StatelessWidget {
  const PromoSlider({
    super.key,
    required this.banners,
    required this.currentPageIndex,
  });

  final List<PromoBannerModel> banners;
  final int currentPageIndex;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<HomeCubit>();
    final indicatorIndex =
        banners.isEmpty ? 0 : currentPageIndex % banners.length;

    return Column(
      children: [
        SizedBox(
          height: 145.h,
          child: PageView.builder(
            controller: cubit.promoController,
            onPageChanged: cubit.onPromoPageChanged,
            itemBuilder: (context, index) {
              final banner = banners[index % banners.length];
              return _PromoBannerCard(banner: banner);
            },
          ),
        ),
        SizedBox(height: 10.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            banners.length,
            (index) => AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: EdgeInsets.symmetric(horizontal: 3.w),
              width: index == indicatorIndex ? 16.w : 6.w,
              height: 6.h,
              decoration: BoxDecoration(
                color: index == indicatorIndex
                    ? AppColors.primary
                    : AppColors.border,
                borderRadius: BorderRadius.circular(99.r),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _PromoBannerCard extends StatelessWidget {
  const _PromoBannerCard({required this.banner});

  final PromoBannerModel banner;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18.r),
      child: SvgPicture.asset(
        banner.imagePath,
        fit: BoxFit.cover,
        width: double.infinity,
        height: 145.h,
      ),
    );
  }
}
