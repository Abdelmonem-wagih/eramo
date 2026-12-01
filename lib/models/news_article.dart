import '../core/locale/bilingual.dart';

/// A real-estate market news/insight card.
class NewsArticle {
  const NewsArticle({
    required this.id,
    required this.title,
    required this.excerpt,
    required this.imageSeed,
    required this.postedDaysAgo,
  });

  final String id;
  final Bilingual title;
  final Bilingual excerpt;
  final String imageSeed;
  final int postedDaysAgo;
}
