import 'package:crocobet/core/errors/failure.dart';

/// Domain failures related to games retrieval.
class GamesFailure extends Failure {
  const GamesFailure(super.message);

  factory GamesFailure.server([String message = 'Failed to load games.']) =>
      GamesFailure(message);
}
