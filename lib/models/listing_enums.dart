import 'package:flutter/widgets.dart';

import '../l10n/app_localizations.dart';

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
