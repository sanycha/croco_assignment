import 'dart:math';

import 'package:crocobet/core/services/token.dart';
import 'package:crocobet/core/typedefs/typedefs.dart';
import 'package:crocobet/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:crocobet/features/auth/data/datasources/biometric_auth_data_source.dart';
import 'package:crocobet/features/auth/data/datasources/user_local_data_source.dart';
import 'package:crocobet/features/auth/data/exceptions/biometric_auth_exceptions.dart';
import 'package:crocobet/features/auth/data/exceptions/mock_auth_exceptions.dart';
import 'package:crocobet/features/auth/data/models/login_credentials.dart';
import 'package:crocobet/features/auth/domain/entities/auth_session.dart';
import 'package:crocobet/features/auth/domain/entities/user.dart';
import 'package:crocobet/features/auth/domain/failures/auth_failure.dart';
import 'package:crocobet/features/auth/domain/repositories/auth_repository.dart';
import 'package:either_dart/either.dart';

/// Repository implementation wiring auth flows to data sources and mapping failures.
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final BiometricAuthDataSource biometricDataSource;
  final UserLocalDataSource userLocalDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.biometricDataSource,
    required this.userLocalDataSource,
  });

  /// Mints a fake token and returns an auth session.
  Future<AuthSession> _issueSession(User user) async {
    final tokenValue =
        'fake-token-${DateTime.now().millisecondsSinceEpoch}-${Random().nextInt(9999)}';
    Token(value: tokenValue);
    return AuthSession(user: user, token: tokenValue);
  }

  @override
  ResultFuture<AuthSession> loginWithCredentials({
    required LoginCredentials credentials,
  }) async {
    try {
      // Run mock login flow and mint a fake token.
      final user = await remoteDataSource.login(credentials);
      await userLocalDataSource.saveUser(user);
      final session = await _issueSession(user);
      return Right(session);
    } on InvalidCredentialsException {
      return const Left(AuthFailure.invalidCredentials());
    } on AuthServerException catch (e) {
      return Left(AuthFailure.server(e.message));
    } catch (x) {
      return const Left(AuthFailure.server());
    }
  }

  @override
  ResultFuture<AuthSession> loginWithBiometrics() async {
    try {
      // Authenticate via biometrics and mint a fake token.
      final user = await biometricDataSource.authenticate();
      await userLocalDataSource.saveUser(user);
      final session = await _issueSession(user);
      return Right(session);
    } on BiometricNotAvailableException {
      return const Left(AuthFailure.biometricUnavailable());
    } on BiometricFailedException catch (e) {
      return Left(AuthFailure.biometricFailed(e.message));
    } catch (_) {
      return const Left(AuthFailure.biometricFailed());
    }
  }

  @override
  Future<bool> canUseBiometrics() async {
    try {
      return await biometricDataSource.isBiometricAvailable();
    } catch (_) {
      return false;
    }
  }

  @override
  Future<AuthSession?> getSavedSession() async {
    final token = await Token.take;
    if (token == null) return null;
    final user = await userLocalDataSource.readUser();
    if (user == null) return null;
    return AuthSession(user: user, token: token);
  }

  @override
  Future<void> clearSession() async {
    await Token.destroy();
    await userLocalDataSource.clear();
  }
}
