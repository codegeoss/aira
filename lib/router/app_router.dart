import 'package:aira/auth/auth.dart';
import 'package:aira/counter/counter.dart';
import 'package:flutter/material.dart';

class AppRouter {
  static const String counterRoute = 'counter-route';
  static const String validateEmailRoute = 'validate-email-route';
  static const String loginRoute = 'login-route';

  static Route<String>? onGenerateRoute(RouteSettings settings) {
    // final args = settings.arguments;
    switch (settings.name) {
      case counterRoute:
        return MaterialPageRoute(
          builder: (context) => const CounterPage(),
        );

      case validateEmailRoute:
        return MaterialPageRoute(
          builder: (context) => const ValidateEmailScreen(),
        );

      case loginRoute:
        return MaterialPageRoute(
          builder: (context) => const LoginScreen(),
        );
    }
    return null;
  }
}
