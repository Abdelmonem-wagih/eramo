import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

/// Horizontally-scrolling row of cards with consistent edge padding and
/// inter-card spacing, used by every "latest X" section on the home feed.
class HorizontalCardList extends StatelessWidget {
  const HorizontalCardList({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    this.height = 326,
  });

  final int itemCount;
  final Widget Function(BuildContext context, int index) itemBuilder;
  final double height;

  @override
  Widget build(BuildContext context) {
    if (itemCount == 0) {
      return SizedBox(
        height: 80,
        child: Center(
          child: Text(
            AppLocalizations.of(context).noResultsForFilter,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
      );
    }
    return SizedBox(
      height: height,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: itemCount,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: itemBuilder,
      ),
    );
  }
}
