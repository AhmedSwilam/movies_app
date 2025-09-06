import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleNotifier extends ValueNotifier<Locale> {
  LocaleNotifier(super.value);

  Future<void> changeLocale(String languageCode) async {
    final newLocale = Locale(languageCode);
    value = newLocale;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('locale', languageCode);
  }

  static Future<Locale> getSavedLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final lang = prefs.getString('locale') ?? 'en';
    return Locale(lang);
  }
}
