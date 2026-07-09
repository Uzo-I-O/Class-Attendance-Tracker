import 'package:attendancetrackerapp/core/models/user_model.dart';

enum AuthStatus {
  unauthenticated,
  authenticating,
  authenticated,
  error
}

class AuthState {
  final AuthStatus status;
  final User? user;
  final String? errorMessage;

  const AuthState({
    required this.status,
    this.user,
    this.errorMessage
  });

  factory AuthState.unauthenticated() {
    return const AuthState(
      status: AuthStatus.unauthenticated,
      user: null,
      errorMessage: null
    );
  }

  factory AuthState.authenticating() {
    return const AuthState(
      status: AuthStatus.authenticating,
      user: null,
      errorMessage: null
    );
  }

  factory AuthState.authenticated(User user) {
    return AuthState(
      status: AuthStatus.authenticated,
      user: user,
      errorMessage: null
    );
  }

  factory AuthState.error(String message) {
    return AuthState(
      status: AuthStatus.error,
      user: null,
      errorMessage: message
    );
  }

  bool get isAuthenticated{
    return status == AuthStatus.authenticated;
  }

  bool get isLoading{
    return status == AuthStatus.authenticating;
  }

  bool get hasError => status == AuthStatus.error;
}