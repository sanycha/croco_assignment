import '../repositories/auth_repository.dart';

/// Use case: clear any persisted auth session/token.
class ClearSession {
  final AuthRepository _repository;

  ClearSession(this._repository);

  /// Clears any persisted session/token.
  Future<void> call() => _repository.clearSession();
}
