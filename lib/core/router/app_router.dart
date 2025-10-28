import 'package:aira/features/features.dart';
import 'package:flutter/material.dart';

class AppRouter {
  static const String counterRoute = 'counter-route';
  static const String validateEmailRoute = 'validate-email-route';
  static const String loginRoute = 'login-route';
  static const String personalRegisterRoute = 'personal-register-route';
  static const String securityRegisterRoute = 'security-register-route';
  static const String forgotPasswordRoute = 'forgot-password-route';
  static const String dashboardRoute = 'dashboard-route';
  static const String searchRoute = 'search-route';
  static const String animeDetailsRoute = 'anime-details-route';

  static Route<String>? onGenerateRoute(RouteSettings settings) {
    final args = settings.arguments;
    switch (settings.name) {
      case validateEmailRoute:
        return MaterialPageRoute(
          builder: (context) => const ValidateEmailScreen(),
        );

      case loginRoute:
        return MaterialPageRoute(
          builder: (context) => const LoginScreen(),
        );

      case personalRegisterRoute:
        final email = args as String?;
        return MaterialPageRoute(
          builder: (context) => PersonalRegistrationScreen(
            email: email,
          ),
        );

      case securityRegisterRoute:
        return MaterialPageRoute(
          builder: (context) => const SecurityRegistrationScreen(),
        );

      case forgotPasswordRoute:
        return MaterialPageRoute(
          builder: (context) => const ForgotPasswordScreen(),
        );

      case dashboardRoute:
        return MaterialPageRoute(builder: (context) => const DashboardScreen());

      case searchRoute:
        final media = args! as TraceMoeResultDto;
        return MaterialPageRoute(
          builder: (context) => SearchScreen(
            media: media,
          ),
        );

      case animeDetailsRoute:
        final media = args! as TraceMoeResultDto;
        return MaterialPageRoute(
          builder: (context) => AnimeDetailScreen(
            media: media,
          ),
        );
    }
    return null;
  }
}
