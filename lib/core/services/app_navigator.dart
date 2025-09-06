import 'package:flutter/material.dart';

class AppNavigator {
  AppNavigator._();

  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();


  static Future<T?> push<T extends Object?, TO extends Object?>(
      BuildContext context, Widget widget) {
    return Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => widget,
        settings: RouteSettings(
          name: _convertToSnakeCase(widget.runtimeType.toString()),
        ),
      ),
    );
  }

  static Future<T?> pushReplacement<T extends Object?, TO extends Object?>(
      BuildContext context, Widget widget) {
    return Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => widget,
        settings: RouteSettings(
          name: _convertToSnakeCase(widget.runtimeType.toString()),
        ),
      ),
    );
  }

  static Future<T?> pushAndRemoveAll<T extends Object?, TO extends Object?>(
      BuildContext context, Widget widget) {
    return Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => widget,
        settings: RouteSettings(
          name: _convertToSnakeCase(widget.runtimeType.toString()),
        ),
      ),
      (_) => false,
    );
  }

  static Future<bool> maybePop<T extends Object?>(BuildContext context,
      [T? result]) {
    return Navigator.maybePop(context, result);
  }

  static bool canPop(BuildContext context) {
    return Navigator.canPop(context);
  }
}

String _convertToSnakeCase(String input) {
  final regex = RegExp(r'(?<=[a-z])[A-Z]');
  return '/${input.replaceAllMapped(regex, (Match match) => '_${match.group(0)!.toLowerCase()}').toLowerCase()}';
}
