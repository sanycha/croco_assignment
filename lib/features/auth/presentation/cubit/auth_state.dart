part of 'auth_cubit.dart';

/// Possible authentication states.
enum AuthStatus { initial, loading, authenticated, failure, biometricLock }

class AuthState extends Equatable {
  final AuthStatus status;
  final User? user;
  final String? token;
  final String? errorMessage;
  final bool canUseBiometrics;
  final bool biometricInProgress;
  final bool biometricPreferenceEnabled;

  /// Aggregate auth state used by AuthCubit.
  const AuthState({
    required this.status,
    this.user,
    this.token,
    this.errorMessage,
    this.canUseBiometrics = false,
    this.biometricInProgress = false,
    this.biometricPreferenceEnabled = false,
  });

  factory AuthState.initial() => const AuthState(status: AuthStatus.initial);

  bool get isLoading => status == AuthStatus.loading || biometricInProgress;

  AuthState copyWith({
    AuthStatus? status,
    User? user,
    String? Function()? token,
    String? Function()? errorMessage,
    bool? canUseBiometrics,
    bool? biometricInProgress,
    bool? biometricPreferenceEnabled,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      token: token != null ? token() : this.token,
      errorMessage:
          errorMessage != null ? errorMessage() : this.errorMessage,
      canUseBiometrics: canUseBiometrics ?? this.canUseBiometrics,
      biometricInProgress: biometricInProgress ?? this.biometricInProgress,
      biometricPreferenceEnabled:
          biometricPreferenceEnabled ?? this.biometricPreferenceEnabled,
    );
  }

  @override
  List<Object?> get props => [
        status,
        user,
        token,
        errorMessage,
        canUseBiometrics,
        biometricInProgress,
        biometricPreferenceEnabled,
      ];
}
