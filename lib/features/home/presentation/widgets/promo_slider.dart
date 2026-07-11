import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';
import '../models/home_models.dart';

class PromoSlider extends StatefulWidget {
  const PromoSlider({
    super.key,
    required this.banners,
  });

  final List<PromoBannerModel> banners;

  @override
  State<PromoSlider> createState() => _PromoSliderState();
}

class _PromoSliderState extends State<PromoSlider> {
  late final PageController _promoController;
  Timer? _promoTimer;
  int _currentPageIndex = 1000;

  @override
  void initState() {
    super.initState();
    _promoController = PageController(initialPage: _currentPageIndex);
    if (widget.banners.length > 1) {
      _promoTimer = Timer.periodic(const Duration(seconds: 2), (_) => _advancePromo());
    }
  }

  void _advancePromo() {
    if (!mounted || !_promoController.hasClients || widget.banners.length <= 1) return;
    
    setState(() {
      _currentPageIndex++;
    });
    _promoController.animateToPage(
      _currentPageIndex,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _promoTimer?.cancel();
    _promoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 145.h,
          child: PageView.builder(
            controller: _promoController,
            onPageChanged: (index) {
              setState(() {
                _currentPageIndex = index;
              });
            },
            itemBuilder: (context, index) {
              final banner = widget.banners[index % widget.banners.length];
              return _PromoBannerCard(banner: banner);
            },
          ),
        ),
        SizedBox(height: 8.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            widget.banners.length,
            (index) {
              final isSelected =
                  (_currentPageIndex % widget.banners.length) == index;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: isSelected ? 16.w : 6.w,
                height: 6.h,
                margin: EdgeInsets.symmetric(horizontal: 3.w),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primary
                      : const Color(0xFFE5E7EB),
                  borderRadius: BorderRadius.circular(3.r),
                ),
              );
            },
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
      borderRadius: BorderRadius.circular(10.r),
      child: Image.asset(
        banner.imagePath,
        fit: BoxFit.cover,
        width: double.infinity,
        height: 145.h,
      ),
    );
  }
}
