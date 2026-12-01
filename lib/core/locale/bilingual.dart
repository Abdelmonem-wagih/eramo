import 'package:flutter/widgets.dart';

import 'locale_controller.dart';

/// A piece of display text with both language variants side by side in the
/// data itself, so a single fake-data record is the source of truth for
/// both languages instead of two parallel lists that can drift apart.
typedef Bilingual = ({String ar, String en});

extension BilingualX on Bilingual {
  String of(BuildContext context) => LocaleController.of(context).isArabic ? ar : en;
}
