import 'package:aira/counter/counter.dart';
import 'package:aira/features/features.dart';
import 'package:flutter/material.dart';

class AppRouter {
  static const String counterRoute = 'counter-route';
  static const String validateEmailRoute = 'validate-email-route';
  static const String loginRoute = 'login-route';
  static const String personalRegisterRoute = 'personal-register-route';
  static const String securityRegisterRoute = 'security-register-route';
  static const String forgotPasswordRoute = 'forgot-password-route';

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

      case personalRegisterRoute:
        return MaterialPageRoute(
          builder: (context) => const PersonalRegistrationScreen(),
        );

      case securityRegisterRoute:
        return MaterialPageRoute(
          builder: (context) => const SecurityRegistrationScreen(),
        );

      case forgotPasswordRoute:
        return MaterialPageRoute(
          builder: (context) => const ForgotPasswordScreen(),
        );
    }
    return null;
  }
}
