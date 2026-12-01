import 'package:flutter/material.dart';

import '../../core/locale/bilingual.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/app_assets.dart';
import '../../l10n/app_localizations.dart';
import '../../models/city_summary.dart';

/// Top bar: menu / notifications / messages on one side, the active-city
/// switcher on the other. The city switcher and the two icon buttons are
/// wired to real (if lightweight) actions — a decorative bell or an inert
/// "Cairo ▾" that never opens anything is the kind of thing that reads as
/// broken the moment someone actually taps it.
class AppHeader extends StatelessWidget {
  const AppHeader({
    super.key,
    required this.selectedCityId,
    required this.cities,
    required this.onCityChanged,
  });

  final String selectedCityId;
  final List<CitySummary> cities;
  final ValueChanged<String> onCityChanged;

  static const _notifications = [
    (
      title: (ar: 'تم الرد على استفسارك', en: 'Your inquiry got a reply'),
      body: (
        ar: 'أحد المعلنين رد على رسالتك بخصوص شقة الشيخ زايد',
        en: 'An advertiser replied to your message about the Sheikh Zayed apartment',
      ),
    ),
    (
      title: (ar: 'عقار جديد يطابق بحثك', en: 'A new property matches your search'),
      body: (
        ar: 'فيلا جديدة للبيع في مدينتي بنفس مواصفات بحثك',
        en: 'A new villa for sale in Madinaty matches your search criteria',
      ),
    ),
    (
      title: (ar: 'تذكير', en: 'Reminder'),
      body: (
        ar: 'استكمل بيانات حسابك لزيادة فرص ظهور إعلاناتك',
        en: 'Complete your account details to boost your listings\' visibility',
      ),
    ),
  ];

  static const _messages = [
    (
      name: (ar: 'بيوت مصر العقارية', en: 'Beyout Masr Real Estate'),
      body: (
        ar: 'تمام، هنبعتلك موعد المعاينة بكرة الساعة 5',
        en: 'Sure, we\'ll send you the viewing appointment tomorrow at 5',
      ),
    ),
    (
      name: (ar: 'جروب السادس G6', en: 'Group Six G6'),
      body: (
        ar: 'الوحدة لسه متاحة، تحب تحدد ميعاد زيارة؟',
        en: 'The unit is still available — would you like to schedule a visit?',
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
      child: Row(
        children: [
          _IconAction(
            // No dedicated hamburger-menu asset has been added to assets/
            // yet (only notification/message/logo/... exist) — falls back
            // to the Material icon so the header still builds; swap this
            // for AppImages.menu once that asset is added.
            materialIcon: Icons.menu_rounded,
            onTap: () => Scaffold.of(context).openDrawer(),
          ),
          const SizedBox(width: 8),
          _IconAction(
            icon: AppImages.notification,
            // Matches the "2" badge already shown for this same mock
            // notification feed in the side menu — one unread count, not
            // two different numbers for the same thing.
            badgeCount: 2,
            onTap: () => _showNotifications(context),
          ),
          const SizedBox(width: 8),
          _IconAction(
            icon: AppImages.message,
            onTap: () => _showMessages(context),
            badgeCount: 5,
          ),
          const Spacer(),
          _CitySwitcher(
            selectedCityId: selectedCityId,
            cities: cities,
            onCityChanged: onCityChanged,
          ),
        ],
      ),
    );
  }

  void _showNotifications(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _SheetList(
        title: AppLocalizations.of(context).notificationsTitle,
        items: _notifications.map((n) => (n.title.of(context), n.body.of(context))).toList(),
      ),
    );
  }

  void _showMessages(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _SheetList(
        title: AppLocalizations.of(context).messagesTitle,
        items: _messages.map((m) => (m.name.of(context), m.body.of(context))).toList(),
      ),
    );
  }
}

class _SheetList extends StatelessWidget {
  const _SheetList({required this.title, required this.items});

  final String title;
  final List<(String, String)> items;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTextStyles.h2),
            const SizedBox(height: 12),
            if (items.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Text(
                  AppLocalizations.of(context).emptyListPlaceholder,
                  style: AppTextStyles.bodySecondary,
                ),
              )
            else
              ...items.map(
                (item) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const CircleAvatar(
                        radius: 18,
                        backgroundColor: AppColors.background,
                        child: Icon(Icons.person_rounded, color: AppColors.textSecondary, size: 18),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.$1, style: AppTextStyles.body),
                            Text(item.$2, style: AppTextStyles.captionMuted, maxLines: 2, overflow: TextOverflow.ellipsis),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _IconAction extends StatelessWidget {
  const _IconAction({this.icon, this.materialIcon, required this.onTap, this.badgeCount})
      : assert(icon != null || materialIcon != null, 'Provide an asset icon or a materialIcon');

  final String? icon;
  final IconData? materialIcon;
  final VoidCallback onTap;
  final int? badgeCount;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.background,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 38,
          height: 38,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              if (icon != null)
                Image.asset(icon!, width: 21, height: 21, color: AppColors.textPrimary)
              else
                Icon(materialIcon, size: 19, color: AppColors.textPrimary),
              if (badgeCount != null)
                Positioned(
                  bottom:10,
                  right: 5,
                  child: Container(
                    constraints: const BoxConstraints(minWidth: 12, minHeight: 12),
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.badge,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.background, width: 1.5),
                    ),
                    child: Text(
                      '$badgeCount',
                      style: AppTextStyles.captionMuted.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 6,
                        height: 1,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CitySwitcher extends StatelessWidget {
  const _CitySwitcher({
    required this.selectedCityId,
    required this.cities,
    required this.onCityChanged,
  });

  final String selectedCityId;
  final List<CitySummary> cities;
  final ValueChanged<String> onCityChanged;

  @override
  Widget build(BuildContext context) {
    final selectedCity = cities.firstWhere((c) => c.id == selectedCityId, orElse: () => cities.first);

    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: () async {
        final picked = await showModalBottomSheet<String>(
          context: context,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          builder: (context) => SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(AppLocalizations.of(context).chooseCityTitle, style: AppTextStyles.h2),
                  ),
                ),
                for (final city in cities)
                  ListTile(
                    title: Text(city.name.of(context), style: AppTextStyles.body),
                    trailing: city.id == selectedCityId
                        ? const Icon(Icons.check_rounded, color: AppColors.primary)
                        : null,
                    onTap: () => Navigator.pop(context, city.id),
                  ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        );
        if (picked != null) onCityChanged(picked);
      },
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(selectedCity.name.of(context), style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w700)),
          const Icon(Icons.keyboard_arrow_down_rounded, size: 18, color: AppColors.textPrimary),
        ],
      ),
    );
  }
}
