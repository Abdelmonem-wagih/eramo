import '../core/locale/bilingual.dart';

class CitySummary {
  const CitySummary({
    required this.id,
    required this.name,
    required this.imageSeed,
    required this.forSaleCount,
    required this.forRentCount,
  });

  final String id;
  final Bilingual name;
  final String imageSeed;
  final int forSaleCount;
  final int forRentCount;
}
