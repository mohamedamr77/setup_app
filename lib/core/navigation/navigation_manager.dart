import 'package:flutter/material.dart';

class NavigationManager {
  static final GlobalKey<NavigatorState> navigationKey = GlobalKey<NavigatorState>();

  static BuildContext? get currentContext => navigationKey.currentContext;

  static Future<void> replace(String page, {Object? arguments}) async {
    final navigator = navigationKey.currentState;
    if (navigator != null) {
      await navigator.pushReplacementNamed(page, arguments: arguments);
    }
  }

  static Future<void> replaceAll(String page, {Object? arguments}) async {
    final navigator = navigationKey.currentState;
    if (navigator != null) {
      if (navigator.canPop()) {
        navigator.popUntil((route) => route.isFirst);
      }
      await navigator.pushReplacementNamed(page, arguments: arguments);
    }
  }

  static Future<void> push(String page, {Object? arguments}) async {
    final navigator = navigationKey.currentState;
    if (navigator != null) {
      await navigator.pushNamed(page, arguments: arguments);
    }
  }

  static Future<void> pushAndRemoveUntil(String page, {Object? arguments}) async {
    final navigator = navigationKey.currentState;
    if (navigator != null) {
      await navigator.pushNamedAndRemoveUntil(page, (route) => false, arguments: arguments);
    }
  }

  static void goBack() {
    final navigator = navigationKey.currentState;
    if (navigator != null && navigator.canPop()) {
      navigator.pop();
    }
  }
}
