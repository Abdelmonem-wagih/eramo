import 'package:flutter/widgets.dart';

import '../l10n/app_localizations.dart';

/// Whether a listing is for sale or for rent — drives price formatting
/// ("شهريا"/"month" suffix + tag color) so a card never shows a "للبيع"
/// (for sale) tag next to a monthly-rent price, or vice versa.
enum ListingOffer { sale, rent }

extension ListingOfferLabel on ListingOffer {
  String label(BuildContext context) {
    final t = AppLocalizations.of(context);
    return switch (this) {
      ListingOffer.sale => t.offerSale,
      ListingOffer.rent => t.offerRent,
    };
  }
}

enum PropertyType { apartment, villa, duplex, studio, penthouse }

extension PropertyTypeLabel on PropertyType {
  String label(BuildContext context) {
    final t = AppLocalizations.of(context);
    return switch (this) {
      PropertyType.apartment => t.propertyTypeApartment,
      PropertyType.villa => t.propertyTypeVilla,
      PropertyType.duplex => t.propertyTypeDuplex,
      PropertyType.studio => t.propertyTypeStudio,
      PropertyType.penthouse => t.propertyTypePenthouse,
    };
  }
}
