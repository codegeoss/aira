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
  static const String animeDetailsRoute = '/anime-details-route';
  static const String landingRoute = '/landing-route';
  static const String bookmarksRoute = '/bookmarks-route';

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
        pageBuilder: (context, state) => _buildFancyTransitionPage(
          key: state.pageKey,
          child: const ValidateEmailScreen(),
        ),
      ),
      GoRoute(
        path: loginRoute,
        name: loginRoute,
        pageBuilder: (context, state) => _buildFancyTransitionPage(
          key: state.pageKey,
          child: const LoginScreen(),
        ),
      ),
      GoRoute(
        path: personalRegisterRoute,
        name: personalRegisterRoute,
        pageBuilder: (context, state) => _buildFancyTransitionPage(
          key: state.pageKey,
          child: const PersonalRegistrationScreen(),
        ),
      ),
      GoRoute(
        path: securityRegisterRoute,
        name: securityRegisterRoute,
        pageBuilder: (context, state) => _buildFancyTransitionPage(
          key: state.pageKey,
          child: const SecurityRegistrationScreen(),
        ),
      ),
      GoRoute(
        path: forgotPasswordRoute,
        name: forgotPasswordRoute,
        pageBuilder: (context, state) => _buildFancyTransitionPage(
          key: state.pageKey,
          child: const ForgotPasswordScreen(),
        ),
      ),
      GoRoute(
        path: dashboardRoute,
        name: dashboardRoute,
        pageBuilder: (context, state) => _buildFancyTransitionPage(
          key: state.pageKey,
          child: const DashboardScreen(),
        ),
      ),
      GoRoute(
        path: animeDetailsRoute,
        name: animeDetailsRoute,
        pageBuilder: (context, state) => _buildFancyTransitionPage(
          key: state.pageKey,
          child: AnimeDetailScreen(
            media: state.extra! as TraceMoeResultDto,
          ),
        ),
      ),
      GoRoute(
        path: landingRoute,
        name: landingRoute,
        pageBuilder: (context, state) => _buildFancyTransitionPage(
          key: state.pageKey,
          child: const LandingScreen(),
        ),
      ),
      GoRoute(
        path: bookmarksRoute,
        name: bookmarksRoute,
        pageBuilder: (context, state) => _buildFancyTransitionPage(
          key: state.pageKey,
          child: const BookmarksScreen(),
        ),
      ),
    ],
  );

  static CustomTransitionPage<void> _buildFancyTransitionPage({
    required Widget child,
    required LocalKey key,
  }) {
    return CustomTransitionPage<void>(
      key: key,
      child: child,
      transitionDuration: const Duration(milliseconds: 600),
      reverseTransitionDuration: const Duration(milliseconds: 400),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final fade = CurvedAnimation(
          parent: animation,
          curve: Curves.easeInOut,
        );

        final offset =
            Tween<Offset>(
              begin: const Offset(
                0.1,
                0.05,
              ),
              end: Offset.zero,
            ).animate(
              CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
            );

        final scale =
            Tween<double>(
              begin: 0.96,
              end: 1,
            ).animate(
              CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
            );

        return FadeTransition(
          opacity: fade,
          child: SlideTransition(
            position: offset,
            child: ScaleTransition(
              scale: scale,
              child: child,
            ),
          ),
        );
      },
    );
  }
}
