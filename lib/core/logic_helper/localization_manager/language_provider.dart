import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../constants/app-constant.dart';
import '../local_data_source.dart';
import '../navigation_manager/navigation_manager.dart';
import 'language_manager.dart';

class LanguageProvider extends ChangeNotifier {
  String apiLanguageCode = LanguageManager.apiArabicCode;
  String languageCode = LanguageManager.arabicCode;
  String selectedLanguage = '';
  bool isArabic = true;

  Future<void> setLanguage(String languageCode) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    LocalDataSourceImpl postLocalDataSource =
        LocalDataSourceImpl(sharedPreferences);
    this.languageCode = languageCode;
    if (languageCode == LanguageManager.englishCode) {
      selectedLanguage = AppConstant.languages[1];
      apiLanguageCode = LanguageManager.englishCode;
    } else {
      selectedLanguage = AppConstant.languages[0];
      apiLanguageCode = LanguageManager.arabicCode;
    }
    if (languageCode == LanguageManager.arabicCode) {
      isArabic = true;
    } else {
      isArabic = false;
    }
    await postLocalDataSource.setLanguageCode(languageCode);
    EasyLocalization.of(NavigationManager.navigatorKey.currentContext!)!
        .setLocale(Locale(languageCode));
    notifyListeners();
  }
}
