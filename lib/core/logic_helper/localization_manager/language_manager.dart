import 'dart:ui';

import 'package:shared_preferences/shared_preferences.dart';

import '../local_data_source.dart';

abstract class LanguageManager {
  static const englishCode = "en";
  static const arabicCode = "ar";

  static Locale localEnglish = const Locale(englishCode);
  static Locale localArabic = const Locale(arabicCode);

  static String apiEnglishCode = "en-US";
  static String apiArabicCode = "ar-SA";

  static final supportedLocalization = [localArabic, localEnglish];

  static Future<String> get currentLanguage async {
    final sharedPreferences = await SharedPreferences.getInstance();
    final postLocalDataSource = LocalDataSourceImpl(sharedPreferences);
    final String? cachedLangCode = await postLocalDataSource.getLanguageCode();
    return cachedLangCode ?? arabicCode;
  }

  static Future<Locale> getLanguage() async {
    const String initialLanguageCode = arabicCode;
    final sharedPreferences = await SharedPreferences.getInstance();
    final postLocalDataSource = LocalDataSourceImpl(sharedPreferences);
    final String? cachedLangCode = await postLocalDataSource.getLanguageCode();

    String selectedLanguage = initialLanguageCode;

    if (cachedLangCode != null) {
      if (cachedLangCode == englishCode) {
        selectedLanguage = englishCode;
      }
    } else {
      await postLocalDataSource.setLanguageCode(initialLanguageCode);
    }

    return Locale(selectedLanguage);
  }
}
