import 'package:flutter/material.dart';

import 'core/locale/locale_controller.dart';
import 'core/theme/app_theme.dart';
import 'l10n/app_localizations.dart';
import 'screens/splash/splash_screen.dart';

void main() {
  runApp(const AmtalakApp());
}

class AmtalakApp extends StatefulWidget {
  const AmtalakApp({super.key});

  @override
  State<AmtalakApp> createState() => _AmtalakAppState();
}

class _AmtalakAppState extends State<AmtalakApp> {
  Locale _locale = const Locale('ar');

  void _setLocale(Locale locale) => setState(() => _locale = locale);

  @override
  Widget build(BuildContext context) {
    return LocaleController(
      locale: _locale,
      setLocale: _setLocale,
      child: MaterialApp(
        title: 'Amtalak',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        locale: _locale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        builder: (context, child) => Directionality(
          textDirection: _locale.languageCode == 'ar' ? TextDirection.rtl : TextDirection.ltr,
          child: child!,
        ),
        home: const SplashScreen(),
      ),
    );
  }
}
