import 'package:crocobet/core/typedefs/typedefs.dart';
import 'package:crocobet/features/auth/data/models/login_credentials.dart';
import '../entities/auth_session.dart';
import '../repositories/auth_repository.dart';

/// Use case: delegate credential login to repository.
class LoginWithCredentials {
  final AuthRepository _repository;

  LoginWithCredentials(this._repository);

  /// Delegates credential login to repository.
  ResultFuture<AuthSession> call(LoginCredentials credentials) {
    return _repository.loginWithCredentials(credentials: credentials);
  }
}
