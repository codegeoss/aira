import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AppRouter {
  static GoRouter get router => _router;
  static SupabaseClient get _supabase => locator<SupabaseClient>();

  static const String validateEmailRoute = '/validate-email-route';
  static const String loginRoute = '/login-route';
  static const String personalRegisterRoute = '/personal-register-route';
  static const String securityRegisterRoute = '/security-register-route';
  static const String forgotPasswordRoute = '/forgot-password-route';
  static const String dashboardRoute = '/dashboard-route';
  static const String animeDetailsRoute = '/anime-details-route';
  static const String landingRoute = '/landing-route';
  static const String bookmarksRoute = '/bookmarks-route';

  GoRouter config() => router;

  static GlobalKey<NavigatorState> get globalNavigatorKey =>
      GlobalKey<NavigatorState>();

  static final _router = GoRouter(
    initialLocation:
        _supabase.auth.currentUser != null &&
            _supabase.auth.currentSession != null
        ? landingRoute
        : validateEmailRoute,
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
        path: animeDetailsRoute,
        name: animeDetailsRoute,
        builder: (context, state) => AnimeDetailScreen(
          media: state.extra! as TraceMoeResultDto,
        ),
      ),
      GoRoute(
        path: landingRoute,
        name: landingRoute,
        builder: (context, state) => const LandingScreen(),
      ),
      GoRoute(
        path: bookmarksRoute,
        name: bookmarksRoute,
        builder: (context, state) => const BookmarksScreen(),
      ),
    ],
  );
}
