// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Amtalak';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get messagesTitle => 'Messages';

  @override
  String get emptyListPlaceholder => 'Nothing new for now';

  @override
  String get chooseCityTitle => 'Choose a city';

  @override
  String get searchHint => 'How can we help you';

  @override
  String searchingForQuery(String query) {
    return 'Searching for \"$query\"';
  }

  @override
  String get navHome => 'Development';

  @override
  String get navOffers => 'Offers';

  @override
  String get navMarket => 'Market';

  @override
  String get navMyProperties => 'My Properties';

  @override
  String get moreTitle => 'More';

  @override
  String get changeLanguageTitle => 'Change language';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get menuFavorites => 'My favorite properties';

  @override
  String get menuAddProperty => 'Add your property';

  @override
  String get menuPackages => 'Buy packages';

  @override
  String get menuLatestProjects => 'Latest projects';

  @override
  String get menuHelpCenter => 'Help center';

  @override
  String get menuCustomerService => 'Customer service';

  @override
  String get menuJoinUs => 'Join us';

  @override
  String get menuLogout => 'Log out';

  @override
  String comingSoonWithFeature(String feature) {
    return '$feature — coming soon';
  }

  @override
  String get viewAllLabel => 'View all';

  @override
  String get allFilterLabel => 'All';

  @override
  String get noResultsForFilter => 'No results match this filter right now';

  @override
  String get featuredBadge => 'Featured';

  @override
  String get projectBadge => 'Project';

  @override
  String byBroker(String broker) {
    return 'By $broker';
  }

  @override
  String propertiesForSaleCount(int count) {
    return 'For sale: $count';
  }

  @override
  String propertiesForRentCount(int count) {
    return 'For rent: $count';
  }

  @override
  String featuredPropertiesInCity(String city) {
    return 'Featured properties in $city';
  }

  @override
  String get topProjectsTitle => 'Top real estate projects in Egypt';

  @override
  String get searchByCityTitle => 'Search your property by city';

  @override
  String get latestApartmentsTitle => 'Latest apartments in Egypt';

  @override
  String get latestVillasTitle => 'Latest villas in Egypt';

  @override
  String get latestDuplexesTitle => 'Latest duplexes in Egypt';

  @override
  String get topNewsTitle => 'Top news';

  @override
  String get actionAddListing => 'Add listing';

  @override
  String get actionAllFeatured => 'All featured properties';

  @override
  String get actionAllProjects => 'All projects';

  @override
  String get actionAllApartments => 'All apartments';

  @override
  String get actionAllVillas => 'All villas';

  @override
  String get actionAllDuplexes => 'All duplexes';

  @override
  String get actionAllNews => 'All news';

  @override
  String get offerSale => 'For sale';

  @override
  String get offerRent => 'For rent';

  @override
  String get propertyTypeApartment => 'Apartment';

  @override
  String get propertyTypeVilla => 'Villa';

  @override
  String get propertyTypeDuplex => 'Duplex';

  @override
  String get propertyTypeStudio => 'Studio';

  @override
  String get propertyTypePenthouse => 'Penthouse';

  @override
  String get currencySuffix => 'EGP';

  @override
  String get rentPeriodSuffix => 'month';

  @override
  String get areaUnit => 'sq.m';

  @override
  String postedDaysAgo(num days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days ago',
      one: 'Yesterday',
      zero: 'Today',
    );
    return '$_temp0';
  }
}
