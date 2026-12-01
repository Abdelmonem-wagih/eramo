import 'package:flutter/material.dart';

import '../../core/locale/bilingual.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/formatters.dart';
import '../../l10n/app_localizations.dart';
import '../../models/listing_enums.dart';
import '../../models/property_listing.dart';
import '../common/app_network_image.dart';
import '../common/favorite_button.dart';
import 'broker_avatar.dart';

/// A single property result card (used for featured / apartments / villas /
/// duplexes lists). Sale and rent listings are visually distinguished —
/// the price suffix, the offer tag color and label always agree with each
/// other, since mixing them up is what makes a feed look broken.
class PropertyCard extends StatelessWidget {
  const PropertyCard({super.key, required this.listing});

  final PropertyListing listing;

  @override
  Widget build(BuildContext context) {
    final isSale = listing.offer == ListingOffer.sale;

    return Container(
      width: 220,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Color(0x0F000000), blurRadius: 10, offset: Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Stack(
            children: [
              AppNetworkImage(
                seed: listing.imageSeed,
                width: double.infinity,
                height: 130,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                fallbackIcon: Icons.apartment_rounded,
              ),
              const Positioned(top: 8, left: 8, child: FavoriteButton()),
              if (listing.isFeatured)
                Positioned(top: 8, right: 8, child: _FeaturedBadge()),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        AppFormatters.price(context, listing.price, listing.offer),
                        style: AppTextStyles.price,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: isSale ? AppColors.saleTag : AppColors.rentTag,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        listing.offer.label(context),
                        style: AppTextStyles.captionMuted.copyWith(
                          color: isSale ? AppColors.saleTagText : AppColors.rentTagText,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  listing.title.of(context),
                  style: AppTextStyles.bodySecondary,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _SpecItem(
                      icon: Icons.square_foot_rounded,
                      label: AppFormatters.area(context, listing.areaSqft),
                    ),
                    const SizedBox(width: 10),
                    _SpecItem(icon: Icons.bed_rounded, label: '${listing.bedrooms}'),
                    const SizedBox(width: 10),
                    _SpecItem(icon: Icons.bathtub_outlined, label: '${listing.bathrooms}'),
                  ],
                ),
                const Divider(height: 18),
                Row(
                  children: [
                  Icon(Icons.location_on, size: 14, color: AppColors.textMuted),
                    Expanded(
                      child: Text(
                        listing.compoundName.of(context),
                        style: AppTextStyles.captionMuted,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.access_time_rounded, size: 12, color: AppColors.textMuted),
                    const SizedBox(width: 4),
                    Text(
                      AppFormatters.postedAgo(context, listing.postedDaysAgo),
                      style: AppTextStyles.captionMuted,
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    BrokerAvatar(initials: listing.brokerInitials),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        AppLocalizations.of(context).byBroker(listing.brokerName.of(context)),
                        style: AppTextStyles.captionMuted,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SpecItem extends StatelessWidget {
  const _SpecItem({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: AppColors.textSecondary),
        const SizedBox(width: 3),
        Text(label, style: AppTextStyles.captionMuted),
      ],
    );
  }
}

class _FeaturedBadge extends StatelessWidget {
  const _FeaturedBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xCC1C1C28),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star_rounded, size: 12, color: AppColors.featuredBadge),
          const SizedBox(width: 3),
          Text(
            AppLocalizations.of(context).featuredBadge,
            style: AppTextStyles.captionMuted.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
