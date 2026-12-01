import '../core/locale/bilingual.dart';
import 'listing_enums.dart';

/// A single property card's data (apartment / villa / duplex / ...).
class PropertyListing {
  const PropertyListing({
    required this.id,
    required this.title,
    required this.price,
    required this.offer,
    required this.propertyType,
    required this.areaSqft,
    required this.bedrooms,
    required this.bathrooms,
    required this.imageSeed,
    required this.brokerName,
    required this.brokerInitials,
    required this.compoundName,
    required this.city,
    required this.postedDaysAgo,
    this.isFeatured = false,
  });

  final String id;
  final Bilingual title;
  final int price;
  final ListingOffer offer;
  final PropertyType propertyType;
  final int areaSqft;
  final int bedrooms;
  final int bathrooms;
  final String imageSeed;
  final Bilingual brokerName;
  final String brokerInitials;
  final Bilingual compoundName;
  final Bilingual city;
  final int postedDaysAgo;
  final bool isFeatured;
}
