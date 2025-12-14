import 'package:crocobet/core/typedefs/typedefs.dart';
import 'package:crocobet/features/auth/data/models/login_credentials.dart';
import 'package:crocobet/features/auth/domain/entities/auth_session.dart';

/// Contract for authentication operations.
abstract class AuthRepository {
  /// Username/password login.
  ResultFuture<AuthSession> loginWithCredentials({
    required LoginCredentials credentials,
  });

  /// Biometric login (face/fingerprint).
  ResultFuture<AuthSession> loginWithBiometrics();

  /// Device capability check.
  Future<bool> canUseBiometrics();

  /// Retrieve persisted session if present.
  Future<AuthSession?> getSavedSession();

  /// Clear session/token.
  Future<void> clearSession();
}
