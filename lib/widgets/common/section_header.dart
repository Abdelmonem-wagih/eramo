import 'package:flutter/material.dart';

import '../../core/theme/app_text_styles.dart';
import '../../l10n/app_localizations.dart';

/// Section title row with a trailing "مشاهدة الكل" link.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.onViewAll,
  });

  final String title;
  final VoidCallback? onViewAll;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: AppTextStyles.sectionTitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          GestureDetector(
            onTap: onViewAll,
            child: Text(AppLocalizations.of(context).viewAllLabel, style: AppTextStyles.link),
          ),
        ],
      ),
    );
  }
}
