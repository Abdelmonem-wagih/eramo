import 'package:flutter/material.dart';

import '../../core/theme/app_text_styles.dart';

/// Small round broker/agency badge — a deterministic color per set of
/// initials so the same broker always reads the same color across cards.
class BrokerAvatar extends StatelessWidget {
  const BrokerAvatar({super.key, required this.initials, this.size = 20});

  final String initials;
  final double size;

  static const _palette = [
    Color(0xFF2B6FE0),
    Color(0xFF2E9E5B),
    Color(0xFFE07D0A),
    Color(0xFF7C4DFF),
    Color(0xFFD6395A),
  ];

  @override
  Widget build(BuildContext context) {
    final color = _palette[initials.hashCode.abs() % _palette.length];
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: Text(
        initials,
        style: AppTextStyles.captionMuted.copyWith(
          color: Colors.white,
          fontSize: size * 0.42,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
