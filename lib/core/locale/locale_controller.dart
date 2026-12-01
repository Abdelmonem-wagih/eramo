import 'package:flutter/material.dart';

/// App-wide current locale + a setter, available to any descendant via
/// [LocaleController.of]. Flipping it also flips text direction (ar = RTL,
/// en = LTR) everywhere, since the UI must read correctly in both languages,
/// not just show translated words inside a layout mirrored for the other one.
class LocaleController extends InheritedWidget {
  const LocaleController({
    super.key,
    required this.locale,
    required this.setLocale,
    required super.child,
  });

  final Locale locale;
  final ValueChanged<Locale> setLocale;

  bool get isArabic => locale.languageCode == 'ar';

  static LocaleController of(BuildContext context) {
    final controller = context.dependOnInheritedWidgetOfExactType<LocaleController>();
    assert(controller != null, 'No LocaleController found in context');
    return controller!;
  }

  @override
  bool updateShouldNotify(LocaleController oldWidget) => oldWidget.locale != locale;
}
