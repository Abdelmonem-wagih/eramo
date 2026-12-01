import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../l10n/app_localizations.dart';
import '../../models/listing_enums.dart';

/// Filter value: null means "الكل" (all).
class OfferFilterTabs extends StatelessWidget {
  const OfferFilterTabs({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final ListingOffer? value;
  final ValueChanged<ListingOffer?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
      child: Row(
        children: [
          _Tab(
            label: AppLocalizations.of(context).allFilterLabel,
            selected: value == null,
            onTap: () => onChanged(null),
          ),
          const SizedBox(width: 8),
          _Tab(
            label: ListingOffer.sale.label(context),
            selected: value == ListingOffer.sale,
            onTap: () => onChanged(ListingOffer.sale),
          ),
          const SizedBox(width: 8),
          _Tab(
            label: ListingOffer.rent.label(context),
            selected: value == ListingOffer.rent,
            onTap: () => onChanged(ListingOffer.rent),
          ),
        ],
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  const _Tab({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.divider,
          ),
        ),
        child: Text(
          label,
          style: AppTextStyles.caption.copyWith(
            color: selected ? Colors.white : AppColors.textSecondary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
