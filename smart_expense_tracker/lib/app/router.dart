// =========================================================
// Smart Expense Tracker
// File : router.dart
// Module : App
// Purpose : Application Routing
// =========================================================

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
    debugLogDiagnostics: true,
    initialLocation: AppRoutes.splash,

    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashPage(),
      ),

      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginPage(),
      ),

      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => const RegisterPage(),
      ),

      GoRoute(
        path: AppRoutes.modeSelection,
        builder: (context, state) => const ModeSelectionPage(),
      ),

      GoRoute(
        path: AppRoutes.familyDashboard,
        builder: (context, state) => const FamilyDashboardPage(),
      ),

      GoRoute(
        path: AppRoutes.retailDashboard,
        builder: (context, state) => const RetailDashboardPage(),
      ),
    ],

    errorBuilder: (context, state) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Page Not Found'),
        ),
        body: Center(
          child: Text(
            'No route found for\n${state.uri}',
            textAlign: TextAlign.center,
          ),
        ),
      );
    },
  );
}