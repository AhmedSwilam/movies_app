import 'package:intl/intl.dart';
import 'package:flutter/widgets.dart';

import '../logic_helper/localization_manager/language_manager.dart';

class DateTimeFormatter {
  static String formatDate(
    BuildContext context,
    String date, {
    String pattern = "dd/MM/yyyy",
  }) {
    final dt = DateTime.parse(date);
    final locale = Localizations.localeOf(context).languageCode;
    return DateFormat(pattern, locale).format(dt);
  }

  static String formatDateWithDay(
    BuildContext context,
    String date, {
    String pattern = "EEEE, dd/MM/yyyy",
  }) {
    final dt = DateTime.parse(date);
    final locale = Localizations.localeOf(context).languageCode;
    return DateFormat(pattern, locale).format(dt);
  }

  static String formatTime(
    BuildContext context,
    String time, {
    String pattern = "HH:mm:ss",
    String? date,
  }) {
    final dt = DateTime.parse("${date ?? '2000-01-01'} $time");
    final locale = Localizations.localeOf(context).languageCode;
    return DateFormat(pattern, locale).format(dt);
  }

  static String formatDateTime(
    BuildContext context,
    String date,
    String time, {
    String pattern = "dd/MM/yyyy HH:mm:ss",
  }) {
    final dt = DateTime.parse("$date $time");
    final locale = Localizations.localeOf(context).languageCode;
    return DateFormat(pattern, locale).format(dt);
  }

  static Future<String> formatTimeFromString(String timeString) async {
    DateTime dateTime = DateFormat("HH:mm:ss.SSSSSSS").parse(timeString);
    String currentLang = await LanguageManager.currentLanguage;

    if (currentLang == LanguageManager.arabicCode) {
      String time = DateFormat('hh:mm', 'ar').format(dateTime);
      String period = dateTime.hour < 12 ? 'صباحاً' : 'مساءً';

      return '$time $period';
    } else {
      return DateFormat('hh:mm a').format(dateTime);
    }
  }
}
