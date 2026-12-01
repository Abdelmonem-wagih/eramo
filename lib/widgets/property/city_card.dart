import 'package:flutter/material.dart';

import '../../core/locale/bilingual.dart';
import '../../core/theme/app_text_styles.dart';
import '../../l10n/app_localizations.dart';
import '../../models/city_summary.dart';
import '../common/app_network_image.dart';

class CityCard extends StatelessWidget {
  const CityCard({super.key, required this.city});

  final CitySummary city;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 0.95,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          fit: StackFit.expand,
          children: [
            AppNetworkImage(seed: city.imageSeed, fallbackIcon: Icons.location_city_rounded),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.black.withValues(alpha: 0), Colors.black.withValues(alpha: 0.75)],
                  stops: const [0.4, 1],
                ),
              ),
            ),
            Positioned(
              left: 12,
              right: 12,
              bottom: 12,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    city.name.of(context),
                    style: AppTextStyles.h2.copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    AppLocalizations.of(context).propertiesForSaleCount(city.forSaleCount),
                    style: AppTextStyles.caption.copyWith(color: Colors.white70),
                  ),
                  Text(
                    AppLocalizations.of(context).propertiesForRentCount(city.forRentCount),
                    style: AppTextStyles.caption.copyWith(color: Colors.white70),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
