import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In ar, this message translates to:
  /// **'املتلك'**
  String get appTitle;

  /// No description provided for @notificationsTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإشعارات'**
  String get notificationsTitle;

  /// No description provided for @messagesTitle.
  ///
  /// In ar, this message translates to:
  /// **'الرسائل'**
  String get messagesTitle;

  /// No description provided for @emptyListPlaceholder.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد جديد الآن'**
  String get emptyListPlaceholder;

  /// No description provided for @chooseCityTitle.
  ///
  /// In ar, this message translates to:
  /// **'اختر المدينة'**
  String get chooseCityTitle;

  /// No description provided for @searchHint.
  ///
  /// In ar, this message translates to:
  /// **'كيف يمكننا مساعدتك'**
  String get searchHint;

  /// No description provided for @searchingForQuery.
  ///
  /// In ar, this message translates to:
  /// **'جاري البحث عن \"{query}\"'**
  String searchingForQuery(String query);

  /// No description provided for @navHome.
  ///
  /// In ar, this message translates to:
  /// **'المطورون'**
  String get navHome;

  /// No description provided for @navOffers.
  ///
  /// In ar, this message translates to:
  /// **'العروض'**
  String get navOffers;

  /// No description provided for @navMarket.
  ///
  /// In ar, this message translates to:
  /// **'السوق'**
  String get navMarket;

  /// No description provided for @navMyProperties.
  ///
  /// In ar, this message translates to:
  /// **'عقاراتي'**
  String get navMyProperties;

  /// No description provided for @moreTitle.
  ///
  /// In ar, this message translates to:
  /// **'المزيد'**
  String get moreTitle;

  /// No description provided for @changeLanguageTitle.
  ///
  /// In ar, this message translates to:
  /// **'تغيير اللغة'**
  String get changeLanguageTitle;

  /// No description provided for @languageArabic.
  ///
  /// In ar, this message translates to:
  /// **'العربية'**
  String get languageArabic;

  /// No description provided for @languageEnglish.
  ///
  /// In ar, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @menuFavorites.
  ///
  /// In ar, this message translates to:
  /// **'عقاراتي المفضلة'**
  String get menuFavorites;

  /// No description provided for @menuAddProperty.
  ///
  /// In ar, this message translates to:
  /// **'أضف عقارك'**
  String get menuAddProperty;

  /// No description provided for @menuPackages.
  ///
  /// In ar, this message translates to:
  /// **'شراء باقات'**
  String get menuPackages;

  /// No description provided for @menuLatestProjects.
  ///
  /// In ar, this message translates to:
  /// **'أحدث المشاريع'**
  String get menuLatestProjects;

  /// No description provided for @menuHelpCenter.
  ///
  /// In ar, this message translates to:
  /// **'مركز المساعدة'**
  String get menuHelpCenter;

  /// No description provided for @menuCustomerService.
  ///
  /// In ar, this message translates to:
  /// **'خدمة العملاء'**
  String get menuCustomerService;

  /// No description provided for @menuJoinUs.
  ///
  /// In ar, this message translates to:
  /// **'إنضم إلينا'**
  String get menuJoinUs;

  /// No description provided for @menuLogout.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get menuLogout;

  /// No description provided for @comingSoonWithFeature.
  ///
  /// In ar, this message translates to:
  /// **'{feature} — قريباً'**
  String comingSoonWithFeature(String feature);

  /// No description provided for @viewAllLabel.
  ///
  /// In ar, this message translates to:
  /// **'مشاهدة الكل'**
  String get viewAllLabel;

  /// No description provided for @allFilterLabel.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get allFilterLabel;

  /// No description provided for @noResultsForFilter.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد نتائج تطابق هذا الفلتر حالياً'**
  String get noResultsForFilter;

  /// No description provided for @featuredBadge.
  ///
  /// In ar, this message translates to:
  /// **'مميز'**
  String get featuredBadge;

  /// No description provided for @projectBadge.
  ///
  /// In ar, this message translates to:
  /// **'مشروع'**
  String get projectBadge;

  /// No description provided for @byBroker.
  ///
  /// In ar, this message translates to:
  /// **'بواسطة {broker}'**
  String byBroker(String broker);

  /// No description provided for @propertiesForSaleCount.
  ///
  /// In ar, this message translates to:
  /// **'عقارات للبيع: {count}'**
  String propertiesForSaleCount(int count);

  /// No description provided for @propertiesForRentCount.
  ///
  /// In ar, this message translates to:
  /// **'عقارات للإيجار: {count}'**
  String propertiesForRentCount(int count);

  /// No description provided for @featuredPropertiesInCity.
  ///
  /// In ar, this message translates to:
  /// **'عقارات مميزة في {city}'**
  String featuredPropertiesInCity(String city);

  /// No description provided for @topProjectsTitle.
  ///
  /// In ar, this message translates to:
  /// **'اهم المشاريع العقارية في مصر'**
  String get topProjectsTitle;

  /// No description provided for @searchByCityTitle.
  ///
  /// In ar, this message translates to:
  /// **'إبحث عن عقارك بالمدينة'**
  String get searchByCityTitle;

  /// No description provided for @latestApartmentsTitle.
  ///
  /// In ar, this message translates to:
  /// **'أحدث الشقق في مصر'**
  String get latestApartmentsTitle;

  /// No description provided for @latestVillasTitle.
  ///
  /// In ar, this message translates to:
  /// **'أحدث الفيلات في مصر'**
  String get latestVillasTitle;

  /// No description provided for @latestDuplexesTitle.
  ///
  /// In ar, this message translates to:
  /// **'أحدث الدوبلكس في مصر'**
  String get latestDuplexesTitle;

  /// No description provided for @topNewsTitle.
  ///
  /// In ar, this message translates to:
  /// **'اهم الأخبار'**
  String get topNewsTitle;

  /// No description provided for @actionAddListing.
  ///
  /// In ar, this message translates to:
  /// **'إضافة إعلان'**
  String get actionAddListing;

  /// No description provided for @actionAllFeatured.
  ///
  /// In ar, this message translates to:
  /// **'كل العقارات المميزة'**
  String get actionAllFeatured;

  /// No description provided for @actionAllProjects.
  ///
  /// In ar, this message translates to:
  /// **'كل المشاريع'**
  String get actionAllProjects;

  /// No description provided for @actionAllApartments.
  ///
  /// In ar, this message translates to:
  /// **'كل الشقق'**
  String get actionAllApartments;

  /// No description provided for @actionAllVillas.
  ///
  /// In ar, this message translates to:
  /// **'كل الفيلات'**
  String get actionAllVillas;

  /// No description provided for @actionAllDuplexes.
  ///
  /// In ar, this message translates to:
  /// **'كل الدوبلكس'**
  String get actionAllDuplexes;

  /// No description provided for @actionAllNews.
  ///
  /// In ar, this message translates to:
  /// **'كل الأخبار'**
  String get actionAllNews;

  /// No description provided for @offerSale.
  ///
  /// In ar, this message translates to:
  /// **'للبيع'**
  String get offerSale;

  /// No description provided for @offerRent.
  ///
  /// In ar, this message translates to:
  /// **'للإيجار'**
  String get offerRent;

  /// No description provided for @propertyTypeApartment.
  ///
  /// In ar, this message translates to:
  /// **'شقة سكنية'**
  String get propertyTypeApartment;

  /// No description provided for @propertyTypeVilla.
  ///
  /// In ar, this message translates to:
  /// **'فيلا'**
  String get propertyTypeVilla;

  /// No description provided for @propertyTypeDuplex.
  ///
  /// In ar, this message translates to:
  /// **'دوبلكس'**
  String get propertyTypeDuplex;

  /// No description provided for @propertyTypeStudio.
  ///
  /// In ar, this message translates to:
  /// **'استوديو'**
  String get propertyTypeStudio;

  /// No description provided for @propertyTypePenthouse.
  ///
  /// In ar, this message translates to:
  /// **'بنتهاوس'**
  String get propertyTypePenthouse;

  /// No description provided for @currencySuffix.
  ///
  /// In ar, this message translates to:
  /// **'ج.م'**
  String get currencySuffix;

  /// No description provided for @rentPeriodSuffix.
  ///
  /// In ar, this message translates to:
  /// **'شهريا'**
  String get rentPeriodSuffix;

  /// No description provided for @areaUnit.
  ///
  /// In ar, this message translates to:
  /// **'م²'**
  String get areaUnit;

  /// No description provided for @postedDaysAgo.
  ///
  /// In ar, this message translates to:
  /// **'{days, plural, zero{اليوم} one{أمس} two{منذ يومين} few{منذ {days} أيام} many{منذ {days} يومًا} other{منذ {days} يوم}}'**
  String postedDaysAgo(num days);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
