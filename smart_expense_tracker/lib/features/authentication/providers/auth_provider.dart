// =========================================================
// Smart Expense Tracker
// File : auth_provider.dart
// Module : Authentication
// =========================================================

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/repositories/auth_repository.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository();
});

final authLoadingProvider = StateProvider<bool>((ref) => false);