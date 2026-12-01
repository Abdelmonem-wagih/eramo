import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';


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
