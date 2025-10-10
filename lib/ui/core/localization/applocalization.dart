import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class AppLocalization {
  static AppLocalization of(BuildContext context) {
    return Localizations.of(context, AppLocalization);
  }

  
  static const _stringsEn = <String, String>{
    'studyVibe': 'StudyVibe',
    'calendar': 'Calendar',
    'login': 'Login',

  };
  static const _stringsUk = <String, String>{
    'studyVibe': 'StudyVibe',
    'calendar': 'Календар',
    'login': 'Логін',
  };
  
  late Locale locale;
  Map<String, String> get _strings => locale.languageCode == 'uk' ? _stringsUk : _stringsEn;


  static String _get(String label, Map<String, String> strings) =>
      strings[label] ?? '[${label.toUpperCase()}]';



  //String get activities => _get('activities');
  String get login => _get('login', _strings);
  String get errorWhileLogin => _get('errorWhileLogin', _strings);
  String get tryAgain => _get('tryAgain', _strings);

  String nameTrips(String name) => _get('nameTrips', _strings).replaceAll('{name}', name);

  String selected(int value) => _get('selected', _strings).replaceAll('{1}', value.toString());}

class AppLocalizationDelegate extends LocalizationsDelegate<AppLocalization> {
  @override
  bool isSupported(Locale locale) => ['en', 'uk'].contains(locale.languageCode);

  @override
  Future<AppLocalization> load(Locale locale) {
    return SynchronousFuture(AppLocalization());
  }

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalization> old) =>
      false;
}