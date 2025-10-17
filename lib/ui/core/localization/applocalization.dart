import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class AppLocalization {
  AppLocalization(this.locale); // Додаємо конструктор

  static AppLocalization of(BuildContext context) {
    return Localizations.of<AppLocalization>(context, AppLocalization)!;
  }

  final Locale locale; // Змінюємо late на final
  static const _stringsEn = <String, String>{
    'studyVibe': 'StudyVibe',
    'calendar': 'Calendar',
    'login': 'Login',
    'errorWhileLogin': 'Error while logging in', // Додаємо переклади
    'tryAgain': 'Try again', // Додаємо переклади
    'home': 'Home',
    'materials': 'Materials',
    'stud_space': 'Study Space',
    'profile': 'Profile',
    'settings': 'Settings',
    'addGoal': 'Add goal',
  };
  static const _stringsUk = <String, String>{
    'studyVibe': 'StudyVibe',
    'calendar': 'Календар',
    'login': 'Логін',
    'errorWhileLogin': 'Помилка під час входу',
    'tryAgain': 'Спробувати знову',
    'home': 'Головна',
    'materials': 'Матеріали',
    'stud_space': 'Навчальний простір',
    'profile': 'Профіль',
    'settings': 'Налаштування',
    'addGoal': 'Додати ціль',

  };

  Map<String, String> get _strings => locale.languageCode == 'uk' ? _stringsUk : _stringsEn;

  static String _get(String label, Map<String, String> strings) =>
      strings[label] ?? '[${label.toUpperCase()}]';

  String get login => _get('login', _strings);
  String get errorWhileLogin => _get('errorWhileLogin', _strings);
  String get tryAgain => _get('tryAgain', _strings);
  String get home => _get('home', _strings);
  String get materials => _get('materials', _strings);
  String get studSpace => _get('stud_space', _strings);
  String get profile => _get('profile', _strings);
  String get calendar => _get('calendar', _strings);
  String get settings => _get('settings', _strings);
  String get addGoal => _get('add_goal', _strings);

  String nameTrips(String name) => _get('nameTrips', _strings).replaceAll('{name}', name);

  String selected(int value) => _get('selected', _strings).replaceAll('{1}', value.toString());
}

class AppLocalizationDelegate extends LocalizationsDelegate<AppLocalization> {
  @override
  bool isSupported(Locale locale) => ['en', 'uk'].contains(locale.languageCode);

  @override
  Future<AppLocalization> load(Locale locale) {
    return SynchronousFuture(AppLocalization(locale)); // Передаємо locale
  }

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalization> old) => false;
}