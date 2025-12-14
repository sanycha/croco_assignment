import 'package:crocobet/core/typedefs/typedefs.dart';

import '../entities/auth_session.dart';
import '../repositories/auth_repository.dart';

/// Use case: delegate biometric login to repository.
class LoginWithBiometrics {
  final AuthRepository _repository;

  LoginWithBiometrics(this._repository);

  /// Delegates biometric login to repository.
  ResultFuture<AuthSession> call() {
    return _repository.loginWithBiometrics();
  }
}
