import 'package:flutter/widgets.dart';

class AppLocalizations {
  AppLocalizations(this.locale);

  final Locale locale;

  static const supportedLocales = [Locale('en'), Locale('lg')];

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static AppLocalizations of(BuildContext context) {
    final result = Localizations.of<AppLocalizations>(context, AppLocalizations);
    assert(result != null, 'No AppLocalizations found in context.');
    return result!;
  }

  static const Map<String, Map<String, String>> _strings = {
    'en': {
      'appName': 'EXODUS',
      'tagline': 'Uganda Church Connect',
      'welcome': 'Welcome back, pilgrim.',
      'activeChurch': 'Active Church',
      'changeChurch': 'Switch Church',
      'dailyWord': 'Daily Word',
      'dailyWordText': 'Your word is a lamp for my feet and a light on my path.',
      'verseRef': 'Psalm 119:105',
    },
    'lg': {
      'appName': 'EXODUS',
      'tagline': 'Okukunga Abakristaayo mu Uganda',
      'welcome': 'Tukwaniriza nate, omutambuze.',
      'activeChurch': 'Ekkanisa Eriwo',
      'changeChurch': 'Kyusa Ekkanisa',
      'dailyWord': 'Ekigambo kya Leero',
      'dailyWordText':
          'Ekigambo kyo kitabaaza eri ebigere byange era musana ku kkubo lyange.',
      'verseRef': 'Zabbuli 119:105',
    },
  };

  String _t(String key) =>
      _strings[locale.languageCode]?[key] ?? _strings['en']![key] ?? key;

  String get appName => _t('appName');
  String get tagline => _t('tagline');
  String get welcome => _t('welcome');
  String get activeChurch => _t('activeChurch');
  String get changeChurch => _t('changeChurch');
  String get dailyWord => _t('dailyWord');
  String get dailyWordText => _t('dailyWordText');
  String get verseRef => _t('verseRef');
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      AppLocalizations.supportedLocales.any(
        (supported) => supported.languageCode == locale.languageCode,
      );

  @override
  Future<AppLocalizations> load(Locale locale) async =>
      AppLocalizations(locale);

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalizations> old) =>
      false;
}
