import '../core/locale/bilingual.dart';

/// A real-estate development / compound card.
class RealEstateProject {
  const RealEstateProject({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.imageSeed,
    required this.brokerName,
    required this.brokerInitials,
    required this.city,
    required this.postedDaysAgo,
  });

  final String id;
  final Bilingual name;
  final Bilingual subtitle;
  final String imageSeed;
  final Bilingual brokerName;
  final String brokerInitials;
  final Bilingual city;
  final int postedDaysAgo;
}
