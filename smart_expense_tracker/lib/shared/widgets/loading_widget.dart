// ==========================================================
// Smart Expense Tracker
// File : loading_widget.dart
// Module : Shared Widgets
// Purpose : Reusable loading indicator.
// ==========================================================

import 'package:flutter/material.dart';

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }
}