import '../models/city_summary.dart';
import '../models/listing_enums.dart';
import '../models/news_article.dart';
import '../models/promo_banner.dart';
import '../models/property_listing.dart';
import '../models/real_estate_project.dart';

/// In-memory fake data standing in for a backend.
///
/// The figures are deliberately varied (price, area, broker, "posted X days
/// ago", city, sale vs. rent) instead of repeating one placeholder card, so
/// the feed reads like a real catalogue rather than a static mock-up. Every
/// display string carries both an Arabic and an English variant side by
/// side, so switching the app language changes the data too, not just the
/// surrounding UI chrome.
class FakeData {
  FakeData._();

  // ---------------------------------------------------------------------
  // Featured listings — "عقارات مميزة في مصر"
  // ---------------------------------------------------------------------
  static final List<PropertyListing> featuredProperties = [
    const PropertyListing(
      id: 'p1',
      title: (
        ar: 'شقة بتشطيب سوبر لوكس وفيو مفتوح على الحديقة',
        en: 'Super lux finished apartment with open garden views',
      ),
      price: 4850000,
      offer: ListingOffer.sale,
      propertyType: PropertyType.apartment,
      areaSqft: 180,
      bedrooms: 3,
      bathrooms: 2,
      imageSeed: 'amtalak-apt-1',
      brokerName: (ar: 'بيوت مصر العقارية', en: 'Beyout Masr Real Estate'),
      brokerInitials: 'بم',
      compoundName: (ar: 'التجمع الخامس، القاهرة الجديدة', en: 'Fifth Settlement, New Cairo'),
      city: (ar: 'القاهرة', en: 'Cairo'),
      postedDaysAgo: 2,
      isFeatured: true,
    ),
    const PropertyListing(
      id: 'p2',
      title: (
        ar: 'فيلا مستقلة بحديقة خاصة وتشطيب كامل',
        en: 'Standalone villa with private garden, fully finished',
      ),
      price: 32000,
      offer: ListingOffer.rent,
      propertyType: PropertyType.villa,
      areaSqft: 420,
      bedrooms: 5,
      bathrooms: 4,
      imageSeed: 'amtalak-villa-1',
      brokerName: (ar: 'جروب السادس G6', en: 'Group Six G6'),
      brokerInitials: 'G6',
      compoundName: (ar: 'كمبوند الشيخ زايد', en: 'Sheikh Zayed Compound'),
      city: (ar: 'الجيزة', en: 'Giza'),
      postedDaysAgo: 4,
      isFeatured: true,
    ),
    const PropertyListing(
      id: 'p3',
      title: (
        ar: 'دوبلكس حديث بروف خاص وتراس واسع',
        en: 'Modern duplex with a private roof and spacious terrace',
      ),
      price: 6200000,
      offer: ListingOffer.sale,
      propertyType: PropertyType.duplex,
      areaSqft: 260,
      bedrooms: 4,
      bathrooms: 3,
      imageSeed: 'amtalak-duplex-1',
      brokerName: (ar: 'سيتي سكيب العقارية', en: 'Cityscape Real Estate'),
      brokerInitials: 'سس',
      compoundName: (ar: 'مدينتي', en: 'Madinaty'),
      city: (ar: 'القاهرة', en: 'Cairo'),
      postedDaysAgo: 1,
      isFeatured: true,
    ),
    const PropertyListing(
      id: 'p4',
      title: (
        ar: 'بنتهاوس بإطلالة بانورامية ومسبح خاص',
        en: 'Penthouse with panoramic views and a private pool',
      ),
      price: 58000,
      offer: ListingOffer.rent,
      propertyType: PropertyType.penthouse,
      areaSqft: 310,
      bedrooms: 4,
      bathrooms: 3,
      imageSeed: 'amtalak-penthouse-1',
      brokerName: (ar: 'دار مصر للتسويق العقاري', en: 'Dar Masr Real Estate Marketing'),
      brokerInitials: 'دم',
      compoundName: (ar: 'العاصمة الإدارية الجديدة', en: 'New Administrative Capital'),
      city: (ar: 'العاصمة الإدارية', en: 'New Capital'),
      postedDaysAgo: 6,
      isFeatured: true,
    ),
  ];

  // ---------------------------------------------------------------------
  // Real-estate projects / compounds — "اهم المشاريع العقارية في مصر"
  // ---------------------------------------------------------------------
  static final List<RealEstateProject> projects = [
    const RealEstateProject(
      id: 'proj1',
      name: (ar: 'كمبوند الشيخ زايد', en: 'Sheikh Zayed Compound'),
      subtitle: (
        ar: 'شقق سكنية فاخرة ومطاعم ومساحات خضراء',
        en: 'Luxury residential units, restaurants and green spaces',
      ),
      imageSeed: 'amtalak-project-1',
      brokerName: (ar: 'جروب السادس G6', en: 'Group Six G6'),
      brokerInitials: 'G6',
      city: (ar: 'الجيزة', en: 'Giza'),
      postedDaysAgo: 4,
    ),
    const RealEstateProject(
      id: 'proj2',
      name: (ar: 'كمبوند مراسي الساحل الشمالي', en: 'Marassi North Coast Compound'),
      subtitle: (
        ar: 'شاليهات أمام البحر مباشرة بخدمات متكاملة',
        en: 'Beachfront chalets with full-service amenities',
      ),
      imageSeed: 'amtalak-project-2',
      brokerName: (ar: 'سيتي سكيب العقارية', en: 'Cityscape Real Estate'),
      brokerInitials: 'سس',
      city: (ar: 'الساحل الشمالي', en: 'North Coast'),
      postedDaysAgo: 9,
    ),
    const RealEstateProject(
      id: 'proj3',
      name: (ar: 'كمبوند العاصمة الجديدة - داون تاون', en: 'New Capital Downtown Compound'),
      subtitle: (
        ar: 'وحدات إدارية وتجارية قريبة من البرج الأيقوني',
        en: 'Administrative and commercial units near the Iconic Tower',
      ),
      imageSeed: 'amtalak-project-3',
      brokerName: (ar: 'دار مصر للتسويق العقاري', en: 'Dar Masr Real Estate Marketing'),
      brokerInitials: 'دم',
      city: (ar: 'العاصمة الإدارية', en: 'New Capital'),
      postedDaysAgo: 12,
    ),
  ];

  // ---------------------------------------------------------------------
  // City summaries — "إبحث عن عقارك بالمدينة"
  // ---------------------------------------------------------------------
  static final List<CitySummary> cities = [
    const CitySummary(
      id: 'city-giza',
      name: (ar: 'الجيزة', en: 'Giza'),
      imageSeed: 'amtalak-city-giza',
      forSaleCount: 612,
      forRentCount: 348,
    ),
    const CitySummary(
      id: 'city-cairo',
      name: (ar: 'القاهرة', en: 'Cairo'),
      imageSeed: 'amtalak-city-cairo',
      forSaleCount: 1247,
      forRentCount: 905,
    ),
    const CitySummary(
      id: 'city-alex',
      name: (ar: 'الإسكندرية', en: 'Alexandria'),
      imageSeed: 'amtalak-city-alex',
      forSaleCount: 389,
      forRentCount: 214,
    ),
    const CitySummary(
      id: 'city-newcapital',
      name: (ar: 'العاصمة الإدارية', en: 'New Capital'),
      imageSeed: 'amtalak-city-newcapital',
      forSaleCount: 523,
      forRentCount: 97,
    ),
  ];

  /// Lookup helper so screens can track the selected city by its stable
  /// [CitySummary.id] instead of by its (locale-dependent) display name.
  static CitySummary cityById(String id) => cities.firstWhere((c) => c.id == id);

  // ---------------------------------------------------------------------
  // Promo banners (hero carousel + mid-feed ad)
  // ---------------------------------------------------------------------
  static final List<PromoBanner> heroBanners = [
    const PromoBanner(
      id: 'banner1',
      title: (ar: 'مبادرة إسكان الموظفين متاحة الآن', en: 'Employee housing initiative now available'),
      ctaLabel: (ar: 'تواصل الآن', en: 'Contact now'),
      imageSeed: 'amtalak-banner-1',
    ),
    const PromoBanner(
      id: 'banner2',
      title: (
        ar: 'تقسيط يصل إلى 10 سنوات على وحدات مختارة',
        en: 'Installments of up to 10 years on selected units',
      ),
      ctaLabel: (ar: 'اعرف أكتر', en: 'Learn more'),
      imageSeed: 'amtalak-banner-2',
    ),
    const PromoBanner(
      id: 'banner3',
      title: (ar: 'استشارة تمويل عقاري مجانية مع خبرائنا', en: 'Free mortgage consultation with our experts'),
      ctaLabel: (ar: 'احجز استشارتك', en: 'Book your consultation'),
      imageSeed: 'amtalak-banner-3',
    ),
  ];

  static const PromoBanner officeBanner = PromoBanner(
    id: 'banner-office',
    title: (ar: 'مكتبك لازم يكون في مكان يليق بيك', en: 'Your office deserves a place worthy of you'),
    ctaLabel: (ar: 'تواصل الآن', en: 'Contact now'),
    imageSeed: 'amtalak-office-banner',
  );

  // ---------------------------------------------------------------------
  // Latest apartments — "أحدث الشقق في مصر"
  // ---------------------------------------------------------------------
  static final List<PropertyListing> latestApartments = [
    const PropertyListing(
      id: 'apt1',
      title: (
        ar: 'شقة سكنية للبيع تشطيب سوبر لوكس قريبة من الخدمات',
        en: 'Residential apartment for sale, super lux finish, near services',
      ),
      price: 4000000,
      offer: ListingOffer.sale,
      propertyType: PropertyType.apartment,
      areaSqft: 175,
      bedrooms: 3,
      bathrooms: 2,
      imageSeed: 'amtalak-apt-2',
      brokerName: (ar: 'جروب السادس G6', en: 'Group Six G6'),
      brokerInitials: 'G6',
      compoundName: (ar: 'الشيخ زايد، الجيزة', en: 'Sheikh Zayed, Giza'),
      city: (ar: 'الجيزة', en: 'Giza'),
      postedDaysAgo: 4,
    ),
    const PropertyListing(
      id: 'apt2',
      title: (
        ar: 'شقة للإيجار مفروشة بالكامل تشطيب حديث',
        en: 'Fully furnished apartment for rent, modern finish',
      ),
      price: 18500,
      offer: ListingOffer.rent,
      propertyType: PropertyType.apartment,
      areaSqft: 140,
      bedrooms: 2,
      bathrooms: 2,
      imageSeed: 'amtalak-apt-3',
      brokerName: (ar: 'بيوت مصر العقارية', en: 'Beyout Masr Real Estate'),
      brokerInitials: 'بم',
      compoundName: (ar: 'مدينة نصر، القاهرة', en: 'Nasr City, Cairo'),
      city: (ar: 'القاهرة', en: 'Cairo'),
      postedDaysAgo: 1,
    ),
    const PropertyListing(
      id: 'apt3',
      title: (
        ar: 'شقة أرضي بحديقة خاصة قريبة من المحاور الرئيسية',
        en: 'Ground-floor apartment with a private garden near main roads',
      ),
      price: 3250000,
      offer: ListingOffer.sale,
      propertyType: PropertyType.apartment,
      areaSqft: 160,
      bedrooms: 3,
      bathrooms: 2,
      imageSeed: 'amtalak-apt-4',
      brokerName: (ar: 'سيتي سكيب العقارية', en: 'Cityscape Real Estate'),
      brokerInitials: 'سس',
      compoundName: (ar: '6 أكتوبر، الجيزة', en: '6th of October, Giza'),
      city: (ar: 'الجيزة', en: 'Giza'),
      postedDaysAgo: 7,
    ),
  ];

  // ---------------------------------------------------------------------
  // Latest villas — "أحدث الفيلات في مصر"
  // ---------------------------------------------------------------------
  static final List<PropertyListing> latestVillas = [
    const PropertyListing(
      id: 'villa1',
      title: (
        ar: 'فيلا مستقلة بتصميم عصري وحمام سباحة خاص',
        en: 'Standalone villa with modern design and a private pool',
      ),
      price: 12500000,
      offer: ListingOffer.sale,
      propertyType: PropertyType.villa,
      areaSqft: 450,
      bedrooms: 5,
      bathrooms: 5,
      imageSeed: 'amtalak-villa-2',
      brokerName: (ar: 'دار مصر للتسويق العقاري', en: 'Dar Masr Real Estate Marketing'),
      brokerInitials: 'دم',
      compoundName: (ar: 'مراسي الساحل الشمالي', en: 'Marassi, North Coast'),
      city: (ar: 'الساحل الشمالي', en: 'North Coast'),
      postedDaysAgo: 3,
    ),
    const PropertyListing(
      id: 'villa2',
      title: (
        ar: 'فيلا توين هاوس للإيجار السنوي بجاردن واسع',
        en: 'Twin-house villa for annual rent with a spacious garden',
      ),
      price: 45000,
      offer: ListingOffer.rent,
      propertyType: PropertyType.villa,
      areaSqft: 320,
      bedrooms: 4,
      bathrooms: 3,
      imageSeed: 'amtalak-villa-3',
      brokerName: (ar: 'جروب السادس G6', en: 'Group Six G6'),
      brokerInitials: 'G6',
      compoundName: (ar: 'بالم هيلز، أكتوبر', en: 'Palm Hills, October'),
      city: (ar: 'الجيزة', en: 'Giza'),
      postedDaysAgo: 5,
    ),
    const PropertyListing(
      id: 'villa3',
      title: (
        ar: 'فيلا ستاند ألون بموقع مميز قرب البوابة الرئيسية',
        en: 'Standalone villa in a prime location near the main gate',
      ),
      price: 15800000,
      offer: ListingOffer.sale,
      propertyType: PropertyType.villa,
      areaSqft: 500,
      bedrooms: 6,
      bathrooms: 5,
      imageSeed: 'amtalak-villa-4',
      brokerName: (ar: 'بيوت مصر العقارية', en: 'Beyout Masr Real Estate'),
      brokerInitials: 'بم',
      compoundName: (ar: 'مدينتي، القاهرة', en: 'Madinaty, Cairo'),
      city: (ar: 'القاهرة', en: 'Cairo'),
      postedDaysAgo: 10,
    ),
  ];

  // ---------------------------------------------------------------------
  // Latest duplexes — "أحدث الدوبلكس في مصر"
  // ---------------------------------------------------------------------
  static final List<PropertyListing> latestDuplexes = [
    const PropertyListing(
      id: 'dup1',
      title: (
        ar: 'دوبلكس روف مع تراس خاص وإطلالة مفتوحة',
        en: 'Rooftop duplex with a private terrace and open views',
      ),
      price: 5400000,
      offer: ListingOffer.sale,
      propertyType: PropertyType.duplex,
      areaSqft: 240,
      bedrooms: 4,
      bathrooms: 3,
      imageSeed: 'amtalak-duplex-2',
      brokerName: (ar: 'سيتي سكيب العقارية', en: 'Cityscape Real Estate'),
      brokerInitials: 'سس',
      compoundName: (ar: 'الرحاب، القاهرة', en: 'Al Rehab, Cairo'),
      city: (ar: 'القاهرة', en: 'Cairo'),
      postedDaysAgo: 2,
    ),
    const PropertyListing(
      id: 'dup2',
      title: (
        ar: 'دوبلكس حديقة للإيجار بتشطيب سوبر لوكس',
        en: 'Garden duplex for rent, super lux finish',
      ),
      price: 28000,
      offer: ListingOffer.rent,
      propertyType: PropertyType.duplex,
      areaSqft: 210,
      bedrooms: 3,
      bathrooms: 3,
      imageSeed: 'amtalak-duplex-3',
      brokerName: (ar: 'دار مصر للتسويق العقاري', en: 'Dar Masr Real Estate Marketing'),
      brokerInitials: 'دم',
      compoundName: (ar: 'الشيخ زايد، الجيزة', en: 'Sheikh Zayed, Giza'),
      city: (ar: 'الجيزة', en: 'Giza'),
      postedDaysAgo: 8,
    ),
    const PropertyListing(
      id: 'dup3',
      title: (
        ar: 'دوبلكس جراج خاص وغرفة خادمة منفصلة',
        en: "Duplex with a private garage and a separate maid's room",
      ),
      price: 7100000,
      offer: ListingOffer.sale,
      propertyType: PropertyType.duplex,
      areaSqft: 280,
      bedrooms: 4,
      bathrooms: 4,
      imageSeed: 'amtalak-duplex-4',
      brokerName: (ar: 'جروب السادس G6', en: 'Group Six G6'),
      brokerInitials: 'G6',
      compoundName: (ar: 'التجمع الخامس، القاهرة', en: 'Fifth Settlement, Cairo'),
      city: (ar: 'القاهرة', en: 'Cairo'),
      postedDaysAgo: 6,
    ),
  ];

  // ---------------------------------------------------------------------
  // Market news — "اهم الأخبار"
  // ---------------------------------------------------------------------
  static final List<NewsArticle> news = [
    const NewsArticle(
      id: 'news1',
      title: (
        ar: 'ارتفاع الطلب على الوحدات السكنية في العاصمة الإدارية',
        en: 'Rising demand for residential units in the New Administrative Capital',
      ),
      excerpt: (
        ar: 'شهد الربع الأخير زيادة ملحوظة في معدلات الحجز بالعاصمة الإدارية '
            'الجديدة مدفوعة بمشروعات البنية التحتية وخطط التمويل الميسر.',
        en: 'The last quarter saw a notable rise in booking rates in the New '
            'Administrative Capital, driven by infrastructure projects and '
            'easier financing plans.',
      ),
      imageSeed: 'amtalak-news-1',
      postedDaysAgo: 1,
    ),
    const NewsArticle(
      id: 'news2',
      title: (
        ar: 'بنوك مصرية تطلق برامج تمويل عقاري بفائدة مخفضة',
        en: 'Egyptian banks launch mortgage programs with reduced interest rates',
      ),
      excerpt: (
        ar: 'أعلنت عدة بنوك عن حزمة تمويل جديدة للوحدات السكنية تستهدف '
            'الشباب وحديثي التعيين بفترات سداد تصل إلى 20 عامًا.',
        en: 'Several banks announced a new financing package for residential '
            'units targeting young people and new hires, with repayment '
            'periods of up to 20 years.',
      ),
      imageSeed: 'amtalak-news-2',
      postedDaysAgo: 3,
    ),
    const NewsArticle(
      id: 'news3',
      title: (
        ar: 'الساحل الشمالي يتصدر طلبات الإيجار الصيفي لعام 2027',
        en: 'North Coast leads summer rental demand for 2027',
      ),
      excerpt: (
        ar: 'أظهرت بيانات السوق تصدر الساحل الشمالي لطلبات الإيجار الموسمي '
            'بزيادة تقارب 22٪ مقارنة بالموسم السابق.',
        en: 'Market data showed the North Coast leading seasonal rental '
            'demand, up about 22% compared to last season.',
      ),
      imageSeed: 'amtalak-news-3',
      postedDaysAgo: 5,
    ),
    const NewsArticle(
      id: 'news4',
      title: (ar: 'قانون جديد لتنظيم عقود الإيجار التمليكي', en: 'New law to regulate rent-to-own contracts'),
      excerpt: (
        ar: 'وافق مجلس الوزراء على مشروع قانون ينظم عقود الإيجار التمليكي '
            'بما يحمي حقوق الملاك والمستأجرين على حدٍ سواء.',
        en: 'The Cabinet approved a draft law regulating rent-to-own '
            "contracts to protect the rights of both owners and tenants.",
      ),
      imageSeed: 'amtalak-news-4',
      postedDaysAgo: 9,
    ),
  ];
}
