import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../core/locale/bilingual.dart';
import '../../core/locale/locale_controller.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/app_assets.dart';
import '../../data/fake_data.dart';
import '../../l10n/app_localizations.dart';
import '../common/app_network_image.dart';

/// Side menu ("القائمة الجانبية") opened from the hamburger icon:
/// language switcher, profile summary, then a stack of rounded action tiles
/// with unread-count badges where relevant.
class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key});

  static const _profileName = (ar: 'عبدالله محمد', en: 'Abdullah Mohamed');
  static const _profileCityId = 'city-cairo';

  List<({String icon, String label, int? badge})> _items(AppLocalizations t) => [
        (icon: AppImages.menuFavorite, label: t.menuFavorites, badge: null),
        (icon: AppImages.menuNotification, label: t.notificationsTitle, badge: 2),
        (icon: AppImages.menuMessages, label: t.messagesTitle, badge: 5),
        (icon: AppImages.menuAddBuilding, label: t.menuAddProperty, badge: null),
        (icon: AppImages.menuPurchasePackages, label: t.menuPackages, badge: null),
        (icon: AppImages.menuLatestProjects, label: t.menuLatestProjects, badge: null),
        (icon: AppImages.menuHelp, label: t.menuHelpCenter, badge: null),
        (icon: AppImages.menuCallCenter, label: t.menuCustomerService, badge: null),
        (icon: AppImages.menuJoin, label: t.menuJoinUs, badge: null),
      ];

  void _showComingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).comingSoonWithFeature(feature))),
    );
  }

  void _showLanguagePicker(BuildContext context) {
    final controller = LocaleController.of(context);
    final t = AppLocalizations.of(context);
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(t.changeLanguageTitle, style: AppTextStyles.h2),
              ),
            ),
            ListTile(
              title: Text(t.languageArabic, style: AppTextStyles.body),
              trailing: controller.isArabic
                  ? const Icon(Icons.check_rounded, color: AppColors.primary)
                  : null,
              onTap: () {
                controller.setLocale(const Locale('ar'));
                Navigator.pop(sheetContext);
              },
            ),
            ListTile(
              title: Text(t.languageEnglish, style: AppTextStyles.body),
              trailing: !controller.isArabic
                  ? const Icon(Icons.check_rounded, color: AppColors.primary)
                  : null,
              onTap: () {
                controller.setLocale(const Locale('en'));
                Navigator.pop(sheetContext);
              },
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final isArabic = LocaleController.of(context).isArabic;
    final profileCity = FakeData.cityById(_profileCityId);

    return Drawer(
      backgroundColor: AppColors.surface,
      width: 300,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Row(
                children: [
                  InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () => _showLanguagePicker(context),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(isArabic ? '🇪🇬' : '🇺🇸', style: const TextStyle(fontSize: 18)),
                          const Icon(
                            Icons.keyboard_arrow_down_rounded,
                            size: 18,
                            color: AppColors.textSecondary,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Spacer(),
                  Text(t.moreTitle, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w700)),
                  const Icon(Icons.chevron_right_outlined, size: 20, color: AppColors.textSecondary),
                ],
              ),
            ),
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.fromBorderSide(BorderSide(color: AppColors.projectTag, width: 1)),
                    ),
                    child: const AppNetworkImage(
                      seed: 'amtalak-user-1',
                      width: 44,
                      height: 44,
                      borderRadius: BorderRadius.all(Radius.circular(22)),
                      fallbackIcon: Icons.person_rounded,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    flex: 4,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _profileName.of(context),
                          style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w700),
                          textAlign: TextAlign.start,
                        ),
                        Text(
                          profileCity.name.of(context),
                          style: AppTextStyles.captionMuted,
                          textAlign: TextAlign.start,
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),

                  InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () => Navigator.pop(context),
                    child: const Padding(
                      padding: EdgeInsets.all(6),
                      child: Icon(Icons.chevron_right_rounded, color: AppColors.textPrimary),
                    ),
                  ),

                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                children: [
                  for (final item in _items(t)) ...[
                    _MenuTile(
                      icon: item.icon,
                      label: item.label,
                      badgeCount: item.badge,
                      onTap: () => _showComingSoon(context, item.label),
                    ),
                    const SizedBox(height: 10),
                  ],
                  _MenuTile(
                    icon: AppImages.menuLogout,
                    label: t.menuLogout,
                    badgeCount: null,
                    isDestructive: true,
                    onTap: () => Navigator.pop(context),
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

class _MenuTile extends StatelessWidget {
  const _MenuTile({
    required this.icon,
    required this.label,
    required this.badgeCount,
    required this.onTap,
    this.isDestructive = false,
  });

  final String icon;
  final String label;
  final int? badgeCount;
  final bool isDestructive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isDestructive ? AppColors.favorite : AppColors.projectTag;
    return Material(
      color: AppColors.menuTileBackground,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          child: Row(
            children: [
              SvgPicture.asset(
                icon,
                width: 18,
                height: 18,
                colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
              ),
              const SizedBox(width: 12),
              Text(
                label,
                style: AppTextStyles.body.copyWith(
                  fontWeight: FontWeight.w600,
                  color: isDestructive ? AppColors.favorite : AppColors.textPrimary,
                ),
              ),
              const Spacer(),
              if (badgeCount != null)
                Container(
                  width: 20,
                  height: 20,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(color: AppColors.badge, shape: BoxShape.circle),
                  child: Text(
                    '$badgeCount',
                    style: AppTextStyles.captionMuted.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 11,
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
