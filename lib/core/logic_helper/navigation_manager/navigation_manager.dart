import 'package:flutter/material.dart';

abstract class NavigationManager {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  /// Push a new screen onto the stack
  static Future<T?>? push<T>(Widget page) {
    return navigatorKey.currentState?.push(
      MaterialPageRoute(builder: (context) => page),
    );
  }

  /// Replace the current screen with a new screen
  static Future<void> pushReplacement(Widget page) async {
    if (navigatorKey.currentState != null) {
      navigatorKey.currentState!.pushReplacement(
        MaterialPageRoute(builder: (context) => page),
      );
    }
  }

  /// Push a new screen and clear all previous screens
  static Future<void> pushAndRemoveUntil(Widget page) async {
    if (navigatorKey.currentState != null) {
      navigatorKey.currentState!.pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => page),
            (route) => false,
      );
    }
  }

  /// Pop the current screen
  static void pop<T>([T? result]) {
    if (navigatorKey.currentState?.canPop() == true) {
      navigatorKey.currentState?.pop(result);
    }
  }

  /// Check if the navigator can pop
  static bool canPop() {
    return navigatorKey.currentState?.canPop() ?? false;
  }

  /// Push a named route onto the stack
  static Future<T?>? pushNamed<T>(String routeName, {Object? arguments}) {
    return navigatorKey.currentState
        ?.pushNamed(routeName, arguments: arguments);
  }

  /// Replace the current screen with a named route
  static Future<T?>? pushReplacementNamed<T, TO>(String routeName,
      {Object? arguments}) {
    return navigatorKey.currentState
        ?.pushReplacementNamed(routeName, arguments: arguments);
  }

  /// Push a named route and remove until a condition is met
  static Future<T?>? pushNamedAndRemoveUntil<T>(
    String routeName, {
    Object? arguments,
    RoutePredicate? predicate,
  }) {
    return navigatorKey.currentState?.pushNamedAndRemoveUntil(
      routeName,
      predicate ?? (route) => false,
      arguments: arguments,
    );
  }
}
