import 'package:flutter/material.dart';

/// Central route names for the app.
abstract final class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String signUp = '/sign-up';
  static const String forgotPassword = '/forgot-password';
  static const String otp = '/otp';
  static const String resetPassword = '/reset-password';
  static const String main = '/main';
}

/// Safe navigation helpers to avoid popping past the root (white screen).
abstract final class AppNavigation {
  static bool canPop(BuildContext context) {
    return Navigator.of(context).canPop();
  }

  static void pop(BuildContext context) {
    if (canPop(context)) {
      Navigator.of(context).pop();
    }
  }

  static void pushNamed(BuildContext context, String routeName) {
    Navigator.of(context).pushNamed(routeName);
  }

  static void pushReplacementNamed(BuildContext context, String routeName) {
    Navigator.of(context).pushReplacementNamed(routeName);
  }

  /// Replaces the entire stack (e.g. after successful login).
  static void pushNamedAndRemoveUntil(
    BuildContext context,
    String routeName,
  ) {
    Navigator.of(context).pushNamedAndRemoveUntil(
      routeName,
      (_) => false,
    );
  }
}
