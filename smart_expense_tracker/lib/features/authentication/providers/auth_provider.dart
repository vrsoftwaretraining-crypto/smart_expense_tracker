import 'package:flutter_riverpod/flutter_riverpod.dart';

final authProvider =
NotifierProvider<AuthNotifier, AuthState>(AuthNotifier.new);

class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() {
    return const AuthState();
  }

  void setLoading(bool value) {
    state = state.copyWith(isLoading: value);
  }
}

class AuthState {
  final bool isLoading;

  const AuthState({
    this.isLoading = false,
  });

  AuthState copyWith({
    bool? isLoading,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
    );
  }
}