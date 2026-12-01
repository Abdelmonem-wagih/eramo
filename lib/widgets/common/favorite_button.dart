import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

/// Circular favorite toggle used on top of card images.
///
/// Kept stateful locally (rather than a static heart everywhere) so tapping
/// it actually reflects back to the user — a card that never responds to a
/// tap reads as broken once real people start poking at it.
class FavoriteButton extends StatefulWidget {
  const FavoriteButton({super.key, this.initiallySaved = false});

  final bool initiallySaved;

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> {
  late bool _saved = widget.initiallySaved;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _saved = !_saved),
      child: Container(
        width: 30,
        height: 30,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(color: Color(0x1A000000), blurRadius: 6),
          ],
        ),
        child: Icon(
          _saved ? Icons.favorite_rounded : Icons.favorite_border_rounded,
          size: 16,
          color: AppColors.favorite,
        ),
      ),
    );
  }
}
