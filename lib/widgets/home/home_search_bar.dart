import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../l10n/app_localizations.dart';

/// "كيف يمكننا مساعدتك" / "How can we help you" search field. Submitting a
/// query gives real feedback (a snackbar) instead of silently doing nothing
/// — a search bar that swallows input without any response is the first
/// thing a new user would flag as broken.
class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.divider),
        ),
        child: TextField(
          textAlign: TextAlign.start,
          style: AppTextStyles.body,
          decoration: InputDecoration(
            hintText: t.searchHint,
            hintStyle: AppTextStyles.bodySecondary,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 13),
            suffixIcon: const Icon(Icons.search_rounded, color: AppColors.textSecondary),
          ),
          onSubmitted: (query) {
            if (query.trim().isEmpty) return;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(t.searchingForQuery(query))),
            );
          },
        ),
      ),
    );
  }
}
