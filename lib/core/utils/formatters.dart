import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

import '../../l10n/app_localizations.dart';
import '../../models/listing_enums.dart';

class AppFormatters {
  AppFormatters._();

  static final NumberFormat _grouped = NumberFormat('#,##0', 'en');


  static String price(BuildContext context, int amount, ListingOffer offer) {
    final t = AppLocalizations.of(context);
    final formatted = '${_grouped.format(amount)} ${t.currencySuffix}';
    return offer == ListingOffer.rent ? '$formatted / ${t.rentPeriodSuffix}' : formatted;
  }

  static String area(BuildContext context, int sqft) =>
      '${_grouped.format(sqft)} ${AppLocalizations.of(context).areaUnit}';

  static String count(int value) => _grouped.format(value);

  static String postedAgo(BuildContext context, int days) {
    return AppLocalizations.of(context).postedDaysAgo(days < 0 ? 0 : days);
  }
}
