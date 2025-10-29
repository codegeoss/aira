import 'package:aira/features/features.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static GoRouter get router => _router;

  static const String validateEmailRoute = '/validate-email-route';
  static const String loginRoute = '/login-route';
  static const String personalRegisterRoute = '/personal-register-route';
  static const String securityRegisterRoute = '/security-register-route';
  static const String forgotPasswordRoute = '/forgot-password-route';
  static const String dashboardRoute = '/dashboard-route';
  static const String searchRoute = '/search-route';
  static const String animeDetailsRoute = '/anime-details-route';

  GoRouter config() => router;

  static GlobalKey<NavigatorState> get globalNavigatorKey =>
      GlobalKey<NavigatorState>();

  static final _router = GoRouter(
    initialLocation: validateEmailRoute,
    navigatorKey: globalNavigatorKey,
    routes: [
      GoRoute(
        path: validateEmailRoute,
        name: validateEmailRoute,
        builder: (context, state) => const ValidateEmailScreen(),
      ),
      GoRoute(
        path: loginRoute,
        name: loginRoute,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: personalRegisterRoute,
        name: personalRegisterRoute,
        builder: (context, state) => const PersonalRegistrationScreen(),
      ),
      GoRoute(
        path: securityRegisterRoute,
        name: securityRegisterRoute,
        builder: (context, state) => const SecurityRegistrationScreen(),
      ),
      GoRoute(
        path: forgotPasswordRoute,
        name: forgotPasswordRoute,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: dashboardRoute,
        name: dashboardRoute,
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(
        path: searchRoute,
        name: searchRoute,
        builder: (context, state) => SearchScreen(
          media: state.extra! as TraceMoeResultDto,
        ),
      ),
      GoRoute(
        path: animeDetailsRoute,
        name: animeDetailsRoute,
        builder: (context, state) => AnimeDetailScreen(
          media: state.extra! as TraceMoeResultDto,
        ),
      ),
    ],
  );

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
