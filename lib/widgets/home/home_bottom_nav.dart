import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/app_assets.dart';
import '../../l10n/app_localizations.dart';

class HomeBottomNav extends StatelessWidget {
  const HomeBottomNav({super.key, required this.currentIndex, required this.onTap});

  final int currentIndex;
  final ValueChanged<int> onTap;

  List<_NavItemData> _items(BuildContext context) {
    final t = AppLocalizations.of(context);
    return [
      (icon: AppImages.developer, label: t.navHome),
      (icon: AppImages.offers, label: t.navOffers),
      (icon: AppImages.shop, label: t.navMarket),
      (icon: AppImages.builds, label: t.navMyProperties),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final items = _items(context);
    return BottomAppBar(
      height: 66,
      padding: EdgeInsets.zero,
      color: AppColors.surface,
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          for (var i = 0; i < items.length; i++)
            _NavItem(item: items[i], selected: currentIndex == i, onTap: () => onTap(i)),
        ],
      ),
    );
  }
}

typedef _NavItemData = ({String icon, String label});

class _NavItem extends StatelessWidget {
  const _NavItem({required this.item, required this.selected, required this.onTap});

  final _NavItemData item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.primary : AppColors.textMuted;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(item.icon, width: 23, height: 23, color: color),
            const SizedBox(height: 3),
            Text(
              item.label,
              style: AppTextStyles.captionMuted.copyWith(
                color: color,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
