import 'dart:convert';

abstract class AppConstant {
  static const String appName = 'National Catering Company';
  static const String translationsPath = 'assets/translations';
  static const String termsAndCondUrl = '';
  static const List<String> languages = [
    'العربية',
    'English'
  ];

  static String printPrettyJson<T>(T json) {
    return const JsonEncoder.withIndent('  ').convert(json);
  }
}
