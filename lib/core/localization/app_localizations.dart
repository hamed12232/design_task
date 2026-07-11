import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class AppLocalizations {
  AppLocalizations(this.locale);

  final Locale locale;

  static const supportedLocales = [Locale('ar'), Locale('en')];
  static const delegate = _AppLocalizationsDelegate();

  static AppLocalizations of(BuildContext context) {
    final localizations = Localizations.of<AppLocalizations>(context, AppLocalizations);
    assert(localizations != null, 'AppLocalizations not found in context');
    return localizations!;
  }

  bool get isArabic => locale.languageCode == 'ar';

  String get appTitle => isArabic ? 'ساري 3' : 'Saree3';
  String get changeCity => isArabic ? 'تغيير' : 'Change';
  String get currentCity => isArabic ? 'طنطا، الغربية' : 'Tanta, Gharbia';
  String get searchHint => isArabic ? 'ابحث عن وجبة أو مطعم' : 'Search for a meal or restaurant';
  String get categoriesTitle => isArabic ? 'الأقسام' : 'Categories';
  String get reorderTitle => isArabic ? 'إعادة الطلب' : 'Reorder';
  String get mostOrderedTitle => isArabic ? 'الأكثر طلباً' : 'Most ordered';
  String get mayLoveTitle => isArabic ? 'قد يعجبك' : 'You may love';
  String get all => isArabic ? 'الكل' : 'All';
  String get specialSale => isArabic ? 'عرض خاص' : 'Special sale';
  String get home => isArabic ? 'الرئيسية' : 'Home';
  String get orders => isArabic ? 'طلباتي' : 'Orders';
  String get notifications => isArabic ? 'الإشعارات' : 'Notifications';
  String get account => isArabic ? 'حساب' : 'Account';
  String get cart => isArabic ? 'السلة' : 'Cart';
  String get loading => isArabic ? 'جار التحميل...' : 'Loading...';
  String get loadFailed => isArabic ? 'تعذر تحميل البيانات' : 'Failed to load data';
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => AppLocalizations.supportedLocales.any(
        (supportedLocale) => supportedLocale.languageCode == locale.languageCode,
      );

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(AppLocalizations(locale));
  }

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalizations> old) => false;
}
