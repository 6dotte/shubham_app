import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shubham_app/utils/utils.dart';

class LanguageProvider with ChangeNotifier {
  Locale _currentLocale = const Locale(Strings.englishCode);

  Locale get currentLocale => _currentLocale;

  Future<void> loadSavedLanguage() async {
    String? langCode = sharedPreferences.getString(Keys.selectedLanguageCode);
    if (langCode != null) {
      _currentLocale = Locale(langCode);
      notifyListeners();
    }
  }

  Future<void> changeLanguage(String languageCode) async {
    _currentLocale = Locale(languageCode);
    notifyListeners();

    await sharedPreferences.setString(Keys.selectedLanguageCode, languageCode);
  }
}
