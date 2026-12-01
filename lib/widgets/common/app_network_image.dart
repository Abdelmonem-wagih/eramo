import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({
    super.key,
    required this.seed,
    this.width,
    this.height,
    this.borderRadius = BorderRadius.zero,
    this.fallbackIcon = Icons.apartment_rounded,
  });

  final String seed;
  final double? width;
  final double? height;
  final BorderRadius borderRadius;
  final IconData fallbackIcon;

  int _resolve(double? value, int fallback) {
    if (value == null || !value.isFinite) return fallback;
    return value.round();
  }

  String get _url {
    final w = _resolve(width, 600);
    final h = _resolve(height, 400);
    return 'https://picsum.photos/seed/$seed/$w/$h';
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: CachedNetworkImage(
        imageUrl: _url,
        width: width,
        height: height,
        fit: BoxFit.cover,
        fadeInDuration: const Duration(milliseconds: 200),
        placeholder: (context, url) => _placeholder(),
        errorWidget: (context, url, error) => _placeholder(),
      ),
    );
  }

  Widget _placeholder() {
    return Container(
      width: width,
      height: height,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFE4E7EC), Color(0xFFF1F2F5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      alignment: Alignment.center,
      child: Icon(fallbackIcon, size: 32, color: AppColors.textMuted),
    );
  }
}
