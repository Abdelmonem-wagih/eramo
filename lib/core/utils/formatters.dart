import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

import '../../l10n/app_localizations.dart';
import '../../models/listing_enums.dart';

class AppFormatters {
  AppFormatters._();

  static final NumberFormat _grouped = NumberFormat('#,##0', 'en');

  /// "4,000,000 ج.م" for a sale, "4,000 ج.م شهريا" for a rent — the period
  /// suffix always matches [offer], so a listing can never show a monthly
  /// price tagged as "للبيع" (for sale) or vice versa.
  static String price(BuildContext context, int amount, ListingOffer offer) {
    final t = AppLocalizations.of(context);
    final formatted = '${_grouped.format(amount)} ${t.currencySuffix}';
    return offer == ListingOffer.rent ? '$formatted / ${t.rentPeriodSuffix}' : formatted;
  }

  static String area(BuildContext context, int sqft) =>
      '${_grouped.format(sqft)} ${AppLocalizations.of(context).areaUnit}';

  static String count(int value) => _grouped.format(value);

  /// "اليوم"/"Today", "أمس"/"Yesterday", "منذ N أيام"/"N days ago" — matches
  /// how a real feed would read instead of always printing the same
  /// "منذ 4 أيام" for every item.
  static String postedAgo(BuildContext context, int days) {
    return AppLocalizations.of(context).postedDaysAgo(days < 0 ? 0 : days);
  }
}
