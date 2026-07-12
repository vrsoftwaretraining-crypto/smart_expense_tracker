import 'package:flutter/material.dart';
import '../core/constants/app_strings.dart';
import 'router.dart';
import 'theme.dart';

class SmartExpenseApp extends StatelessWidget {
  const SmartExpenseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,

      title: AppStrings.appName,
      theme: AppTheme.lightTheme,

      darkTheme: AppTheme.darkTheme,

      themeMode: ThemeMode.system,

      routerConfig: AppRouter.router,
    );
  }
}