import '../entities/auth_session.dart';
import '../repositories/auth_repository.dart';

/// Use case: retrieve a persisted session if available.
class GetSavedSession {
  final AuthRepository _repository;

  GetSavedSession(this._repository);

  /// Returns persisted session if token exists.
  Future<AuthSession?> call() => _repository.getSavedSession();
}
