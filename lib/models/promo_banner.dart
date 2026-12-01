import '../core/locale/bilingual.dart';

/// A hero/promo banner slide (housing initiative, office-space ad, ...).
class PromoBanner {
  const PromoBanner({
    required this.id,
    required this.title,
    required this.ctaLabel,
    required this.imageSeed,
  });

  final String id;
  final Bilingual title;
  final Bilingual ctaLabel;
  final String imageSeed;
}
