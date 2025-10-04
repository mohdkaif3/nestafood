import 'package:flutter/material.dart';

class NavigationService {
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static Future<Future<Object?>> navigateTo(String routeName, {Object? arguments}) async {
    return navigatorKey.currentState!.pushNamed(routeName, arguments: arguments);
  }

  static void goBack() {
    navigatorKey.currentState!.pop();
  }

  static Future<Future<Object?>> navigateReplacement(String routeName, {Object? arguments}) async {
    return navigatorKey.currentState!.pushReplacementNamed(routeName, arguments: arguments);
  }
}