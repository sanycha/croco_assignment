import 'package:crocobet/features/auth/data/models/login_credentials.dart';
import 'package:crocobet/features/auth/domain/entities/auth_session.dart';
import 'package:crocobet/features/auth/domain/entities/user.dart';
import 'package:crocobet/features/auth/domain/usecases/check_biometric_availability.dart';
import 'package:crocobet/features/auth/domain/usecases/clear_session.dart';
import 'package:crocobet/features/auth/domain/usecases/get_saved_session.dart';
import 'package:crocobet/features/auth/domain/usecases/login_with_biometrics.dart';
import 'package:crocobet/features/auth/domain/usecases/login_with_credentials.dart';
import 'package:crocobet/core/settings/settings.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final LoginWithCredentials _loginWithCredentials;
  final LoginWithBiometrics _loginWithBiometrics;
  final CheckBiometricAvailability _checkBiometricAvailability;
  final GetSavedSession _getSavedSession;
  final ClearSession _clearSession;
  final Settings _settings;

  // Coordinates auth flows, session cache, and biometric preference.
  AuthCubit(
    this._loginWithCredentials,
    this._loginWithBiometrics,
    this._checkBiometricAvailability,
    this._getSavedSession,
    this._clearSession,
    this._settings,
  ) : super(AuthState.initial());

  /// Initializes biometric availability, preference, and restores sessions.
  Future<void> initialize() async {
    final supported = await _checkBiometricAvailability();
    final prefEnabled = await _settings.isBiometricEnabled();
    emit(
      state.copyWith(
        canUseBiometrics: supported,
        biometricPreferenceEnabled: prefEnabled,
      ),
    );

    final savedSession = await _getSavedSession();
    if (savedSession != null && supported && prefEnabled) {
      emit(
        state.copyWith(
          status: AuthStatus.biometricLock,
          user: savedSession.user,
          token: () => savedSession.token,
        ),
      );
      await loginWithBiometrics();
    } else if (savedSession != null) {
      emit(
        state.copyWith(
          user: savedSession.user,
          token: () => savedSession.token,
        ),
      );
    }
  }

  /// Persists and enables biometric login preference.
  Future<void> enableBiometricPreference() async {
    await _settings.setBiometricEnabled(true);
    emit(state.copyWith(biometricPreferenceEnabled: true));
  }

  /// Disables biometric login preference.
  Future<void> disableBiometricPreference() async {
    await _settings.setBiometricEnabled(false);
    emit(state.copyWith(biometricPreferenceEnabled: false));
  }

  /// Performs credential login and emits loading/success/failure states.
  Future<void> login(String username, String password) async {
    if (state.isLoading) return;

    emit(state.copyWith(status: AuthStatus.loading, errorMessage: () => null));

    final result = await _loginWithCredentials(
      LoginCredentials(username: username, password: password),
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AuthStatus.failure,
          errorMessage: () => failure.message,
        ),
      ),
      (session) => _setAuthenticated(session),
    );
  }

  /// Performs biometric login flow and updates state accordingly.
  Future<void> loginWithBiometrics() async {
    if (state.biometricInProgress) return;

    emit(state.copyWith(biometricInProgress: true, errorMessage: () => null));

    final result = await _loginWithBiometrics();

    emit(state.copyWith(biometricInProgress: false));

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AuthStatus.failure,
          errorMessage: () => failure.message,
        ),
      ),
      (session) => _setAuthenticated(session),
    );
  }

  /// Resets auth status to initial without altering biometric preference.
  void resetStatus() {
    emit(
      state.copyWith(
        status: AuthStatus.initial,
        user: null,
        token: () => null,
        biometricInProgress: false,
        errorMessage: () => null,
      ),
    );
  }

  /// Clears session/token and returns to unauthenticated state.
  Future<void> logout() async {
    await _clearSession();
    emit(
      state.copyWith(
        status: AuthStatus.initial,
        user: null,
        token: () => null,
        biometricInProgress: false,
        errorMessage: () => null,
      ),
    );
  }

  /// Helper to emit authenticated state with given session.
  void _setAuthenticated(AuthSession session) {
    emit(
      state.copyWith(
        status: AuthStatus.authenticated,
        user: session.user,
        token: () => session.token,
      ),
    );
  }
}
