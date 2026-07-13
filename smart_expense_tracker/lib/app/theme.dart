
import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';


class AppTheme {
AppTheme._();

// Light Theme
static ThemeData get lightTheme {
return ThemeData(
useMaterial3: true,
brightness: Brightness.light,
colorSchemeSeed: AppColors.primary,
scaffoldBackgroundColor: AppColors.background,
appBarTheme: const AppBarTheme(
centerTitle: true,
elevation: 0,
),
);
}

// Dark Theme
static ThemeData get darkTheme {
return ThemeData(
useMaterial3: true,
brightness: Brightness.dark,
colorSchemeSeed: AppColors.primary,
appBarTheme: const AppBarTheme(
centerTitle: true,
elevation: 0,
),
);
}
}
