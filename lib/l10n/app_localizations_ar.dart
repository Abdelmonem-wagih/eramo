// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'املتلك';

  @override
  String get notificationsTitle => 'الإشعارات';

  @override
  String get messagesTitle => 'الرسائل';

  @override
  String get emptyListPlaceholder => 'لا يوجد جديد الآن';

  @override
  String get chooseCityTitle => 'اختر المدينة';

  @override
  String get searchHint => 'كيف يمكننا مساعدتك';

  @override
  String searchingForQuery(String query) {
    return 'جاري البحث عن \"$query\"';
  }

  @override
  String get navHome => 'المطورون';

  @override
  String get navOffers => 'العروض';

  @override
  String get navMarket => 'السوق';

  @override
  String get navMyProperties => 'عقاراتي';

  @override
  String get moreTitle => 'المزيد';

  @override
  String get changeLanguageTitle => 'تغيير اللغة';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get menuFavorites => 'عقاراتي المفضلة';

  @override
  String get menuAddProperty => 'أضف عقارك';

  @override
  String get menuPackages => 'شراء باقات';

  @override
  String get menuLatestProjects => 'أحدث المشاريع';

  @override
  String get menuHelpCenter => 'مركز المساعدة';

  @override
  String get menuCustomerService => 'خدمة العملاء';

  @override
  String get menuJoinUs => 'إنضم إلينا';

  @override
  String get menuLogout => 'تسجيل الخروج';

  @override
  String comingSoonWithFeature(String feature) {
    return '$feature — قريباً';
  }

  @override
  String get viewAllLabel => 'مشاهدة الكل';

  @override
  String get allFilterLabel => 'الكل';

  @override
  String get noResultsForFilter => 'لا توجد نتائج تطابق هذا الفلتر حالياً';

  @override
  String get featuredBadge => 'مميز';

  @override
  String get projectBadge => 'مشروع';

  @override
  String byBroker(String broker) {
    return 'بواسطة $broker';
  }

  @override
  String propertiesForSaleCount(int count) {
    return 'عقارات للبيع: $count';
  }

  @override
  String propertiesForRentCount(int count) {
    return 'عقارات للإيجار: $count';
  }

  @override
  String featuredPropertiesInCity(String city) {
    return 'عقارات مميزة في $city';
  }

  @override
  String get topProjectsTitle => 'اهم المشاريع العقارية في مصر';

  @override
  String get searchByCityTitle => 'إبحث عن عقارك بالمدينة';

  @override
  String get latestApartmentsTitle => 'أحدث الشقق في مصر';

  @override
  String get latestVillasTitle => 'أحدث الفيلات في مصر';

  @override
  String get latestDuplexesTitle => 'أحدث الدوبلكس في مصر';

  @override
  String get topNewsTitle => 'اهم الأخبار';

  @override
  String get actionAddListing => 'إضافة إعلان';

  @override
  String get actionAllFeatured => 'كل العقارات المميزة';

  @override
  String get actionAllProjects => 'كل المشاريع';

  @override
  String get actionAllApartments => 'كل الشقق';

  @override
  String get actionAllVillas => 'كل الفيلات';

  @override
  String get actionAllDuplexes => 'كل الدوبلكس';

  @override
  String get actionAllNews => 'كل الأخبار';

  @override
  String get offerSale => 'للبيع';

  @override
  String get offerRent => 'للإيجار';

  @override
  String get propertyTypeApartment => 'شقة سكنية';

  @override
  String get propertyTypeVilla => 'فيلا';

  @override
  String get propertyTypeDuplex => 'دوبلكس';

  @override
  String get propertyTypeStudio => 'استوديو';

  @override
  String get propertyTypePenthouse => 'بنتهاوس';

  @override
  String get currencySuffix => 'ج.م';

  @override
  String get rentPeriodSuffix => 'شهريا';

  @override
  String get areaUnit => 'م²';

  @override
  String postedDaysAgo(num days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'منذ $days يوم',
      many: 'منذ $days يومًا',
      few: 'منذ $days أيام',
      two: 'منذ يومين',
      one: 'أمس',
      zero: 'اليوم',
    );
    return '$_temp0';
  }
}
