import 'package:flutter/material.dart';
import '../../../../core/constants/app_assets.dart';

class LocalizedText {
  const LocalizedText({
    required this.ar,
    required this.en,
  });

  final String ar;
  final String en;

  String resolve(Locale locale) {
    return locale.languageCode == 'ar' ? ar : en;
  }
}

class PromoBannerModel {
  const PromoBannerModel({
    required this.imagePath,
  });

  final String imagePath;
}

class CategoryModel {
  const CategoryModel({
    required this.title,
    required this.imagePath,
  });

  final LocalizedText title;
  final String imagePath;
}

class ReorderRestaurantModel {
  const ReorderRestaurantModel({
    required this.title,
    required this.description,
    required this.icon,
    required this.colors,
    this.imagePath,
  });

  final LocalizedText title;
  final LocalizedText description;
  final IconData icon;
  final List<Color> colors;
  final String? imagePath;
}

class MostOrderedProductModel {
  const MostOrderedProductModel({
    required this.title,
    required this.addons,
    required this.prepTime,
    required this.price,
    required this.rating,
    required this.imagePath,
  });

  final LocalizedText title;
  final List<LocalizedText> addons;
  final LocalizedText prepTime;
  final LocalizedText price;
  final double rating;
  final String imagePath;
}

class MayLoveOfferModel {
  const MayLoveOfferModel({
    required this.foodName,
    required this.restaurantName,
    required this.price,
    required this.deliveryTime,
    required this.imagePath,
    this.logoPath,
  });

  final LocalizedText foodName;
  final LocalizedText restaurantName;
  final LocalizedText price;
  final LocalizedText deliveryTime;
  final String imagePath;
  final String? logoPath;
}

class HomeContentModel {
  const HomeContentModel({
    required this.promoBanners,
    required this.categories,
    required this.reorderRestaurants,
    required this.mostOrderedProducts,
    required this.mayLoveOffers,
  });

  final List<PromoBannerModel> promoBanners;
  final List<CategoryModel> categories;
  final List<ReorderRestaurantModel> reorderRestaurants;
  final List<MostOrderedProductModel> mostOrderedProducts;
  final List<MayLoveOfferModel> mayLoveOffers;
}

class HomeMockData {
  const HomeMockData._();

  static HomeContentModel get content {
    return HomeContentModel(
      promoBanners: [
        const PromoBannerModel(imagePath: AppAssets.promoBanner),
        const PromoBannerModel(imagePath: AppAssets.promoBanner),
        const PromoBannerModel(imagePath: AppAssets.promoBanner),
      ],
      categories: [
        const CategoryModel(
          title: LocalizedText(ar: 'الطلب السريع', en: 'Quick order'),
          imagePath: AppAssets.categoryFastDelivery,
        ),
        const CategoryModel(
          title: LocalizedText(ar: 'المطاعم', en: 'Restaurants'),
          imagePath: AppAssets.categoryRestaurants,
        ),
        const CategoryModel(
          title: LocalizedText(ar: 'بقال', en: 'Grocery'),
          imagePath: AppAssets.categoryGrocery,
        ),
        const CategoryModel(
          title: LocalizedText(ar: 'عروض', en: 'Offers'),
          imagePath: AppAssets.categoryOffers,
        ),
      ],
      reorderRestaurants: [
        const ReorderRestaurantModel(
          title: LocalizedText(ar: 'مطعم هندي', en: 'Mandi House'),
          description: LocalizedText(ar: 'وجبة العائلة', en: 'Family meal'),
          icon: Icons.outdoor_grill_rounded,
          colors: [Color(0xFF0B6F77), Color(0xFF21C7A7)],
          imagePath: AppAssets.mandiHouseLogo,
        ),
        const ReorderRestaurantModel(
          title: LocalizedText(ar: 'طلب سريع', en: 'Quick order'),
          description: LocalizedText(ar: 'متجر السلام', en: 'Al Salam store'),
          icon: Icons.bolt_rounded,
          colors: [Color(0xFFFFA332), Color(0xFFFFD36C)],
          imagePath: AppAssets.quickOrderLogo,
        ),
      ],
      mostOrderedProducts: [
        const MostOrderedProductModel(
          title: LocalizedText(ar: 'كوك دور', en: 'Cook Door'),
          addons: [
            LocalizedText(ar: 'برجر + أجنحة للشواية', en: 'Burger + grilled wings'),
          ],
          prepTime: LocalizedText(ar: '45 دقيقة', en: '45 min'),
          price: LocalizedText(ar: '15 ج', en: '15 EGP'),
          rating: 4.5,
          imagePath: AppAssets.mostOrderedCookDoor,
        ),
        const MostOrderedProductModel(
          title: LocalizedText(ar: 'سكينرا كافية', en: 'Spectra Cafe'),
          addons: [
            LocalizedText(ar: 'بيتزا + مشروبات', en: 'Pizza + drinks'),
          ],
          prepTime: LocalizedText(ar: '45 دقيقة', en: '45 min'),
          price: LocalizedText(ar: '9 ج', en: '9 EGP'),
          rating: 4.5,
          imagePath: AppAssets.mostOrderedSpectra,
        ),
        const MostOrderedProductModel(
          title: LocalizedText(ar: 'وجبة الكباب', en: 'Kebab meal'),
          addons: [
            LocalizedText(ar: 'صوص الثوم', en: 'Garlic sauce'),
            LocalizedText(ar: 'بطاطس', en: 'Fries'),
          ],
          prepTime: LocalizedText(ar: '45 دقيقة', en: '45 min'),
          price: LocalizedText(ar: '35 ج', en: '35 EGP'),
          rating: 4.5,
          imagePath: AppAssets.mostOrderedMeal,
        ),
      ],
      mayLoveOffers: [
        const MayLoveOfferModel(
          foodName: LocalizedText(ar: 'وجبة الأكيله', en: 'Akela meal'),
          restaurantName: LocalizedText(ar: 'مطعم هندي', en: 'Mandi House'),
          price: LocalizedText(ar: '30 ج', en: '30 EGP'),
          deliveryTime: LocalizedText(ar: '60 دقيقة', en: '60 min'),
          imagePath: AppAssets.mayLoveFood,
          logoPath: AppAssets.mandiHouseLogo,
        ),
        const MayLoveOfferModel(
          foodName: LocalizedText(ar: 'وجبة الأكيله', en: 'Akela meal'),
          restaurantName: LocalizedText(ar: 'مطعم هندي', en: 'Mandi House'),
          price: LocalizedText(ar: '30 ج', en: '30 EGP'),
          deliveryTime: LocalizedText(ar: '60 دقيقة', en: '60 min'),
          imagePath: AppAssets.mayLoveFood,
          logoPath: AppAssets.mandiHouseLogo,
        ),
      ],
    );
  }
}
