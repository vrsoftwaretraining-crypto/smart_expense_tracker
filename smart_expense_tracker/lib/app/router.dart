import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/constants/app_routes.dart';
import '../features/splash/presentation/pages/splash_page.dart';
import '../features/authentication/presentation/pages/login_page.dart';
import '../features/authentication/presentation/pages/register_page.dart';
import '../features/mode_selection/presentation/pages/mode_selection_page.dart';
import '../features/family/dashboard/presentation/pages/family_dashboard_page.dart';
import '../features/retail/dashboard/presentation/pages/retail_dashboard_page.dart';

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: '/',

    routes: [

      GoRoute(
        path: '/',
        builder: (context, state) => const SplashPage(),
      ),

      GoRoute(
        path: AppRoutes.login
        builder: (context, state) => const LoginPage(),
      ),

      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterPage(),
      ),

      GoRoute(
        path: '/mode-selection',
        builder: (context, state) => const ModeSelectionPage(),
      ),

      GoRoute(
        path: '/family-dashboard',
        builder: (context, state) => const FamilyDashboardPage(),
      ),

      GoRoute(
        path: '/retail-dashboard',
        builder: (context, state) => const RetailDashboardPage(),
      ),

    ],
  );
}