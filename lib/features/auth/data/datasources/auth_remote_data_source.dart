import 'dart:math';

import 'package:crocobet/core/config/app_config.dart';
import 'package:crocobet/features/auth/data/loaders/mock_user_loader.dart';
import 'package:crocobet/features/auth/data/exceptions/mock_auth_exceptions.dart';
import 'package:crocobet/features/auth/data/models/login_credentials.dart';
import 'package:crocobet/features/auth/data/models/user_model.dart';

/// Simulates a remote auth API with delay, random failure, and credential check.
class AuthRemoteDataSource {
  AuthRemoteDataSource({
    this.delay = const Duration(milliseconds: 800),
    this.failureRate = 0.1,
  }) : _random = Random();

  final Duration delay;
  final double failureRate;
  final Random _random;

  /// Mimics a backend login: waits, randomly fails, validates creds, and returns mock user data.
  Future<UserModel> login(LoginCredentials credentials) async {
    await Future.delayed(delay);

    if (_random.nextDouble() < failureRate) {
      throw const AuthServerException('Temporary server issue. Please retry.');
    }

    if (credentials.username != AppConfig.demoUsername ||
        credentials.password != AppConfig.demoPassword) {
      throw const InvalidCredentialsException(
        'User or password does not match the configured credentials.',
      );
    }

    // Fake data
    return MockUserLoader.load();
  }
}
